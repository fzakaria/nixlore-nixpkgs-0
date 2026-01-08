From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] switch-to-configuration-ng: fix systemd reexec/reload
Date: Thu, 08 Jan 2026 20:31:52 +0000
Message-ID: <478188.patch.a9b7bb3ec413@nixpkgs.nixlore.dev>
In-Reply-To: <478188@nixpkgs.nixlore.dev>
References: <478188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478188/commits/a9b7bb3ec4132376d2096e70aa873b4ec5e67566
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to systemd's D-Bus API documentation, a `Reloading` signal
will be sent with the value `false` will be sent when reloading has
finished (indicating that reloading is not active). The entire
reloading sequence has two signals, the with the first value
indicating that reloading has started (active = true). Thus, we must
wait for the active value to be false before we can continue.

(cherry picked from commit de220b0a65d67140ad599cc41e92a79687e81c5a)
---
 .../sw/switch-to-configuration-ng/src/src/main.rs  | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 6d13b3c7605f..84b13e3b0593 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -1158,19 +1158,19 @@ won't take effect until you reboot the system.
     let submitted_jobs = Rc::new(RefCell::new(HashMap::new()));
     let finished_jobs = Rc::new(RefCell::new(HashMap::new()));
 
-    let systemd_reload_status = Rc::new(RefCell::new(false));
+    let systemd_is_reloading = Rc::new(RefCell::new(false));
 
     systemd
         .subscribe()
         .context("Failed to subscribe to systemd dbus messages")?;
 
-    let _systemd_reload_status = systemd_reload_status.clone();
+    let _systemd_is_reloading = systemd_is_reloading.clone();
     let reloading_token = systemd
         .match_signal(
             move |signal: OrgFreedesktopSystemd1ManagerReloading,
                   _: &LocalConnection,
                   _msg: &Message| {
-                *_systemd_reload_status.borrow_mut() = signal.active;
+                *_systemd_is_reloading.borrow_mut() = signal.active;
 
                 true
             },
@@ -1690,10 +1690,12 @@ won't take effect until you reboot the system.
     // just in case the new one has trouble communicating with the running pid 1.
     if restart_systemd {
         eprintln!("restarting systemd...");
+        *systemd_is_reloading.borrow_mut() = true;
         _ = systemd.reexecute(); // we don't get a dbus reply here
 
         log::debug!("waiting for systemd restart to finish");
-        while !*systemd_reload_status.borrow() {
+
+        while *systemd_is_reloading.borrow() {
             _ = dbus_conn
                 .process(Duration::from_millis(500))
                 .context("Failed to process dbus messages")?;
@@ -1706,9 +1708,11 @@ won't take effect until you reboot the system.
         .context("Failed to reset failed units")?;
 
     // Make systemd reload its units.
+    *systemd_is_reloading.borrow_mut() = true;
     _ = systemd.reload(); // we don't get a dbus reply here
     log::debug!("waiting for systemd reload to finish");
-    while !*systemd_reload_status.borrow() {
+
+    while *systemd_is_reloading.borrow() {
         _ = dbus_conn
             .process(Duration::from_millis(500))
             .context("Failed to process dbus messages")?;
