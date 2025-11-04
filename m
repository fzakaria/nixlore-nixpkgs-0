From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wlock: cleanup
Date: Tue, 04 Nov 2025 17:18:16 +0000
Message-ID: <458530.patch.93cc30545fbc@nixpkgs.nixlore.dev>
In-Reply-To: <458530@nixpkgs.nixlore.dev>
References: <458530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458530/commits/93cc30545fbc70d25a12929e3fc7d86e5e917896
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlock/package.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wl/wlock/package.nix b/pkgs/by-name/wl/wlock/package.nix
index b9001a86d369..a11b00955c29 100644
--- a/pkgs/by-name/wl/wlock/package.nix
+++ b/pkgs/by-name/wl/wlock/package.nix
@@ -2,13 +2,15 @@
   lib,
   stdenv,
   fetchFromGitea,
-  libxcrypt,
   pkg-config,
+  wayland-scanner,
   wayland,
   wayland-protocols,
   libxkbcommon,
-  wayland-scanner,
+  libxcrypt,
+  nix-update-script,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "wlock";
   version = "1.0";
@@ -25,28 +27,30 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Makefile --replace-fail 'chmod 4755' 'chmod 755'
   '';
 
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+  ];
+
   buildInputs = [
-    libxcrypt
     wayland
     wayland-protocols
     libxkbcommon
+    libxcrypt
   ];
 
-  strictDeps = true;
-
   makeFlags = [
     "PREFIX=$(out)"
     ("WAYLAND_SCANNER=" + lib.getExe wayland-scanner)
   ];
 
-  nativeBuildInputs = [
-    pkg-config
-    wayland-scanner
-  ];
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Sessionlocker for Wayland compositors that support the ext-session-lock-v1 protocol";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Only;
     homepage = "https://codeberg.org/sewn/wlock";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ fliegendewurst ];
