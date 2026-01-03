From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: change D-Bus method call timeout
Date: Sat, 03 Jan 2026 01:17:08 +0000
Message-ID: <476456.patch.17cf80ec05bd@nixpkgs.nixlore.dev>
In-Reply-To: <476456@nixpkgs.nixlore.dev>
References: <476456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476456/commits/17cf80ec05bd828dab5ac10d743fb1ffdeced000
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the D-Bus method call timeout to be consistent with what is used
by systemd.

(cherry picked from commit 17e9c813be209fc28b01ea91a4f6ab2399df68de)
---
 pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 2641aba9f13a..6d13b3c7605f 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -84,6 +84,9 @@ const RELOAD_BY_ACTIVATION_LIST_FILE: &str = "/run/nixos/activation-reload-list"
 const DRY_RESTART_BY_ACTIVATION_LIST_FILE: &str = "/run/nixos/dry-activation-restart-list";
 const DRY_RELOAD_BY_ACTIVATION_LIST_FILE: &str = "/run/nixos/dry-activation-reload-list";
 
+// Reuse the same default timeout that systemd uses. See https://github.com/systemd/systemd/blob/8b4278d12ec55cc3f96764bc8197e1055fbb6d3f/src/libsystemd/sd-bus/bus-internal.h#L312
+const BUS_TIMEOUT: Duration = Duration::from_secs(25);
+
 #[derive(Debug, Clone, PartialEq)]
 enum Action {
     Switch,
@@ -908,7 +911,7 @@ fn systemd1_proxy(conn: &LocalConnection) -> Proxy<'_, &LocalConnection> {
     conn.with_proxy(
         "org.freedesktop.systemd1",
         "/org/freedesktop/systemd1",
-        Duration::from_millis(10000),
+        BUS_TIMEOUT,
     )
 }
 
@@ -916,7 +919,7 @@ fn login1_proxy(conn: &LocalConnection) -> Proxy<'_, &LocalConnection> {
     conn.with_proxy(
         "org.freedesktop.login1",
         "/org/freedesktop/login1",
-        Duration::from_millis(10000),
+        BUS_TIMEOUT,
     )
 }
 
