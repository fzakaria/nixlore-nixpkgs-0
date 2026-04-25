From: "Joaqim Planstedt" <mail@joaqim.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ntfyr: present window on CLI reactivation in background mode
Date: Sat, 25 Apr 2026 17:44:15 +0000
Message-ID: <513415.patch.37dd5cd044b3@nixpkgs.nixlore.dev>
In-Reply-To: <513415@nixpkgs.nixlore.dev>
References: <513415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513415/commits/37dd5cd044b33ad14c2751190cd58285f2758e07
X-GitHub-Login: Joaqim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When start-in-background=true, the GtkApplication primary instance ran
headless and absorbed every subsequent ntfyr invocation as a remote
command_line dispatch -- whose gate also refused to create a window,
leaving the GUI unreachable while notifications kept working.

Patch the command_line gate to mirror the activate handler: only
suppress the initial window on first launch; always present a window
on reactivation.

Assisted-by: Claude Code (model claude-opus-4-7)
---
 ...s-present-window-on-cli-reactivation.patch | 31 +++++++++++++++++++
 pkgs/by-name/nt/ntfyr/package.nix             | 10 ++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/nt/ntfyr/always-present-window-on-cli-reactivation.patch

diff --git a/pkgs/by-name/nt/ntfyr/always-present-window-on-cli-reactivation.patch b/pkgs/by-name/nt/ntfyr/always-present-window-on-cli-reactivation.patch
new file mode 100644
index 000000000000..36fe5c139664
--- /dev/null
+++ b/pkgs/by-name/nt/ntfyr/always-present-window-on-cli-reactivation.patch
@@ -0,0 +1,31 @@
+diff --git a/src/application.rs b/src/application.rs
+index 5bb0193..14a2bc3 100644
+--- a/src/application.rs
++++ b/src/application.rs
+@@ -114,7 +114,11 @@ mod imp {
+             let is_daemon = arguments.get(1).map(|x| x.to_str()) == Some(Some("--daemon"));
+             let app = self.obj();
+ 
+-            if self.hold_guard.get().is_none() {
++            // Capture whether the primary instance was already running BEFORE we
++            // touch hold_guard, so we can distinguish first launch from a CLI
++            // reactivation of an existing background instance.
++            let already_running = self.hold_guard.get().is_some();
++            if !already_running {
+                 app.ensure_rpc_running();
+             }
+ 
+@@ -130,7 +134,12 @@ mod imp {
+             let start_in_background = settings.boolean("start-in-background");
+             let has_window = app.imp().window.borrow().upgrade().is_some();
+ 
+-            if !start_in_background || has_window {
++            // start-in-background only suppresses the window on the very first
++            // launch (e.g. XDG autostart at login). Any subsequent CLI invocation
++            // -- including launcher activations against a background primary
++            // instance -- must always present a window, mirroring the semantics
++            // of the `activate` handler above.
++            if already_running || !start_in_background || has_window {
+                 app.ensure_window_present();
+             } else {
+                 debug!("Starting in background from command line as requested by preferences");
diff --git a/pkgs/by-name/nt/ntfyr/package.nix b/pkgs/by-name/nt/ntfyr/package.nix
index af54218a1a82..a139acec53d8 100644
--- a/pkgs/by-name/nt/ntfyr/package.nix
+++ b/pkgs/by-name/nt/ntfyr/package.nix
@@ -40,6 +40,16 @@ stdenv.mkDerivation {
     hash = "sha256-ch4fKWH2dw1eGBvJcP6JOYu34DFLXXkbhju2KNDgHzw=";
   };
 
+  patches = [
+    # Without this patch, when ntfyr is launched at login with start-in-background=true
+    # the GtkApplication primary instance lives on D-Bus without ever creating a window,
+    # and every subsequent CLI invocation (launcher click or `ntfyr` from a shell) is
+    # absorbed as a remote command_line dispatch whose gate also refuses to create the
+    # window -- making the GUI unreachable while notifications keep working.
+    # Upstream: https://github.com/tobagin/Ntfyr
+    ./always-present-window-on-cli-reactivation.patch
+  ];
+
   nativeBuildInputs = [
     appstream
     appstream-glib
