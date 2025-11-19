From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wl-clicker: cleanup
Date: Wed, 19 Nov 2025 07:25:11 +0000
Message-ID: <463112.patch.37c9a46f4b64@nixpkgs.nixlore.dev>
In-Reply-To: <463112@nixpkgs.nixlore.dev>
References: <463112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463112/commits/37c9a46f4b64a83d024f293126bfe2ab3629f28c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-clicker/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
index cf98ccccc065..122a36f5cc88 100644
--- a/pkgs/by-name/wl/wl-clicker/package.nix
+++ b/pkgs/by-name/wl/wl-clicker/package.nix
@@ -5,6 +5,7 @@
   wayland-scanner,
   wlr-protocols,
   wayland,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,22 +21,28 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "phoneticalb";
     repo = "wl-clicker";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-+k3iZOv12WbqpeYbYjIXBIB4mO2DrY1pl+MJn2B+cZA=";
   };
 
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    install build/wl-clicker $out/bin/wl-clicker
+    install -D build/wl-clicker --target-directory="$out"/bin
 
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Wayland autoclicker";
-    longDescription = "Script for auto clicking at incredibly high speeds - user must be a part of `input` group to run.";
+    longDescription = ''
+      Script for auto clicking at incredibly high speeds - user must
+      be a part of `input` group to run.
+    '';
     homepage = "https://github.com/phoneticalb/wl-clicker";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.Flameopathic ];
