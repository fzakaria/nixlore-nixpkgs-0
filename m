From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bicgl: cleanup
Date: Wed, 15 Jul 2026 23:58:39 +0000
Message-ID: <542408.patch.dc0feca5115a@nixpkgs.nixlore.dev>
In-Reply-To: <542408@nixpkgs.nixlore.dev>
References: <542408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542408/commits/dc0feca5115a2e2532af139bf25b318a7deb592a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bicgl/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bi/bicgl/package.nix b/pkgs/by-name/bi/bicgl/package.nix
index 8264f84440df..99e20ba817aa 100644
--- a/pkgs/by-name/bi/bicgl/package.nix
+++ b/pkgs/by-name/bi/bicgl/package.nix
@@ -9,19 +9,20 @@
   libglut,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "bicgl";
   version = "1.3.60-unstable-2018-04-06";
 
-  owner = "BIC-MNI";
-
   src = fetchFromGitHub {
-    inherit owner;
+    owner = "BIC-MNI";
     repo = "bicgl";
     rev = "61a035751c9244fcca1edf94d6566fa2a709ce90";
     sha256 = "0lzirdi1mf4yl8srq7vjn746sbydz7h0wjh7wy8gycy6hq04qrg4";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     libminc
@@ -41,7 +42,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "https://github.com/${owner}/bicgl";
+    homepage = "https://github.com/BIC-MNI/bicgl";
     description = "Brain Imaging Centre graphics library";
     maintainers = with lib.maintainers; [ bcdarwin ];
     platforms = lib.platforms.unix;
