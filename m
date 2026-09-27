From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentyrian: 2.1.20221123 -> 2.1.20260913, adopt
Date: Sun, 27 Sep 2026 15:19:59 +0000
Message-ID: <567536.patch.83fd08f76a1e@nixpkgs.nixlore.dev>
In-Reply-To: <567536@nixpkgs.nixlore.dev>
References: <567536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567536/commits/83fd08f76a1e5c3ed6cf46f8cf3911d57bd09bab
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentyrian/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opentyrian/package.nix b/pkgs/by-name/op/opentyrian/package.nix
index 8e9578c0a7e6..901c69edc650 100644
--- a/pkgs/by-name/op/opentyrian/package.nix
+++ b/pkgs/by-name/op/opentyrian/package.nix
@@ -6,22 +6,23 @@
   SDL2,
   SDL2_net,
   pkg-config,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentyrian";
-  version = "2.1.20221123";
+  version = "2.1.20260913";
 
   src = fetchFromGitHub {
     owner = "opentyrian";
     repo = "opentyrian";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-fVcc8v1c9uU72X6afEo4VoMo6YuDECQSwDQ/TQjgwUY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zAYn8/JKGtjj3REuQ3WeeKlQ+ifuhwEF7m3ixg/5154=";
   };
 
   data = fetchzip {
     url = "https://camanis.net/tyrian/tyrian21.zip";
-    sha256 = "1biz6hf6s7qrwn8ky0g6p8w7yg715w7yklpn6258bkks1s15hpdb";
+    hash = "sha256-q11Ygg56zoWKMPbS6Q8v4Tx/OLrmAT+R5RkfbRw0P64=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -39,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r $data/* $out/share/games/tyrian/
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = ''Open source port of the game "Tyrian"'';
     mainProgram = "opentyrian";
@@ -49,5 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
         gpl2Plus # opentyrian
         unfree # First-party assets we bundle
       ];
+    maintainers = with lib.maintainers; [ iedame ];
   };
 })
