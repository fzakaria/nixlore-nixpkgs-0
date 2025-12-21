From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kwm: drop
Date: Sun, 21 Dec 2025 16:46:37 +0000
Message-ID: <473014.patch.5b8fe10a5c75@nixpkgs.nixlore.dev>
In-Reply-To: <473014@nixpkgs.nixlore.dev>
References: <473014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473014/commits/5b8fe10a5c758d20f7fd1d1ad83de14c7315ffe0
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kw/kwm/org.nixos.kwm.plist | 26 -----------------
 pkgs/by-name/kw/kwm/package.nix         | 39 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/kw/kwm/org.nixos.kwm.plist
 delete mode 100644 pkgs/by-name/kw/kwm/package.nix

diff --git a/pkgs/by-name/kw/kwm/org.nixos.kwm.plist b/pkgs/by-name/kw/kwm/org.nixos.kwm.plist
deleted file mode 100644
index eafce2ab4a46..000000000000
--- a/pkgs/by-name/kw/kwm/org.nixos.kwm.plist
+++ /dev/null
@@ -1,26 +0,0 @@
-<?xml version="1.0" encoding="UTF-8"?>
-<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
-<plist version="1.0">
-<dict>
-  <key>Label</key>
-  <string>org.nixos.kwm</string>
-  <key>ProgramArguments</key>
-  <array>
-    <string>@out@/kwm</string>
-  </array>
-  <key>KeepAlive</key>
-  <true/>
-  <key>Sockets</key>
-  <dict>
-    <key>Listeners</key>
-    <dict>
-      <key>SockServiceName</key>
-      <string>3020</string>
-      <key>SockType</key>
-      <string>dgram</string>
-      <key>SockFamily</key>
-      <string>IPv4</string>
-  </dict>
-</dict>
-</dict>
-</plist>
diff --git a/pkgs/by-name/kw/kwm/package.nix b/pkgs/by-name/kw/kwm/package.nix
deleted file mode 100644
index 0f1c13640cc7..000000000000
--- a/pkgs/by-name/kw/kwm/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kwm";
-  version = "4.0.5";
-
-  src = fetchzip {
-    stripRoot = false;
-    url = "https://github.com/koekeishiya/kwm/releases/download/v${version}/Kwm-${version}.zip";
-    sha256 = "1ld1vblg3hmc6lpb8p2ljvisbkijjkijf4y87z5y1ia4k8pk7mxb";
-  };
-
-  # TODO: Build this properly once we have swiftc.
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp kwmc $out/bin/kwmc
-    cp kwm overlaylib.dylib $out
-
-    mkdir -p $out/Library/LaunchDaemons
-    cp ${./org.nixos.kwm.plist} $out/Library/LaunchDaemons/org.nixos.kwm.plist
-    substituteInPlace $out/Library/LaunchDaemons/org.nixos.kwm.plist --subst-var out
-  '';
-
-  meta = {
-    description = "Tiling window manager with focus follows mouse for OSX";
-    homepage = "https://github.com/koekeishiya/kwm";
-    downloadPage = "https://github.com/koekeishiya/kwm/releases";
-    platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ lnl7 ];
-    mainProgram = "kwmc";
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 50ebf60ae40f..fbdec1270afc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -805,6 +805,7 @@ mapAliases {
   kube3d = throw "'kube3d' has been renamed to/replaced by 'k3d'"; # Converted to throw 2025-10-27
   kubei = throw "'kubei' has been renamed to/replaced by 'kubeclarity'"; # Converted to throw 2025-10-27
   kubo-migrator-all-fs-repo-migrations = throw "'kubo-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
+  kwm = throw "'kwm' has been removed since upstream is a 404"; # Added 2025-12-21
   languageMachines.frog = frog; # Added 2025-10-7
   languageMachines.frogdata = frogdata; # Added 2025-10-7
   languageMachines.libfolia = libfolia; # Added 2025-10-7
