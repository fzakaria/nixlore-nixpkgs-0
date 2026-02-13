From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rumno: fix NixOS module + pidfile permissions
Date: Fri, 13 Feb 2026 21:28:36 +0000
Message-ID: <490227.patch.2412a60603fb@nixpkgs.nixlore.dev>
In-Reply-To: <490227@nixpkgs.nixlore.dev>
References: <490227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490227/commits/2412a60603fb1e4912fb4351d945eb600ca66d7c
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/rumno.nix | 9 ++++++---
 pkgs/by-name/ru/rumno/package.nix     | 7 +++++++
 2 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/rumno.nix b/nixos/modules/services/misc/rumno.nix
index d0c07e460f67..6dc69876bc52 100644
--- a/nixos/modules/services/misc/rumno.nix
+++ b/nixos/modules/services/misc/rumno.nix
@@ -38,9 +38,12 @@ in
       after = [ "graphical-session-pre.target" ];
 
       serviceConfig = {
-        Type = "dbus";
-        BusName = "de.rumno.v1";
-        ExecStart = "${cfg.package}/bin/rumno daemon --foreground ${lib.escapeShellArgs cfg.extraArgs}";
+        Type = "forking";
+        PIDFile = "/tmp/rumno/rumno.pid";
+
+        # rumno-background daemonizes itself; make systemd track the daemon via PIDFile.
+        ExecStartPre = "${pkgs.coreutils}/bin/rm -f /tmp/rumno/rumno.pid";
+        ExecStart = "${cfg.package}/bin/rumno-background ${lib.escapeShellArgs cfg.extraArgs}";
         Restart = "on-failure";
         RestartSec = 1;
 
diff --git a/pkgs/by-name/ru/rumno/package.nix b/pkgs/by-name/ru/rumno/package.nix
index 08809b841b77..0278c902605d 100644
--- a/pkgs/by-name/ru/rumno/package.nix
+++ b/pkgs/by-name/ru/rumno/package.nix
@@ -28,6 +28,13 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-1FyDMdOO7m6y2oX/+VH5LxBwimz7fXM59eOeiffBnOI=";
 
+  # rumno-background uses daemonize and sets an overly restrictive umask (0o777),
+  # resulting in an unreadable/unwritable PID file under /tmp/rumno.
+  postPatch = ''
+    substituteInPlace src/common/daemon.rs \
+      --replace-fail "        .umask(0o777)" "        .umask(0o077)"
+  '';
+
   nativeBuildInputs = [
     pkg-config
   ];
