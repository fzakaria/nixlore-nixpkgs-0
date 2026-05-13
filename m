From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jalv: 1.6.8 -> 1.10.0
Date: Wed, 13 May 2026 07:04:36 +0000
Message-ID: <519669.patch.e4231ae4de0c@nixpkgs.nixlore.dev>
In-Reply-To: <519669@nixpkgs.nixlore.dev>
References: <519669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519669/commits/e4231ae4de0c6715bfa9dc528e4ab46cdb3b5403
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jalv/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jalv/package.nix b/pkgs/by-name/ja/jalv/package.nix
index 4e574bab4c30..5f63446ad51c 100644
--- a/pkgs/by-name/ja/jalv/package.nix
+++ b/pkgs/by-name/ja/jalv/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jalv";
-  version = "1.6.8";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "drobilla";
     repo = "jalv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MAQoc+WcuoG6Psa44VRaZ2TWB2LBpvf6EmqbUZPUf38=";
+    hash = "sha256-lH4fqjXT6a5NZZiCUuBViDp8ht3CUFPsii5vWIQJezc";
   };
 
   nativeBuildInputs = [
@@ -54,9 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     (lib.mesonEnable "portaudio" (!useJack))
     (lib.mesonEnable "jack" useJack)
-    (lib.mesonEnable "gtk2" false)
     (lib.mesonEnable "gtk3" (!useQt))
     (lib.mesonEnable "qt5" useQt)
+    (lib.mesonEnable "qt6" false)
+    (lib.mesonEnable "man_html" false)
   ];
 
   meta = {
