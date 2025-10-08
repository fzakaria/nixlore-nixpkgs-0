From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] frog: 0.13.7 -> 0.34
Date: Wed, 08 Oct 2025 18:49:16 +0000
Message-ID: <450024.patch.b62c89bf7bd9@nixpkgs.nixlore.dev>
In-Reply-To: <450024@nixpkgs.nixlore.dev>
References: <450024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450024/commits/b62c89bf7bd96500fd4e27361b8ada7cb33f0e2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace icu60 with icu.
Add libexttextcat dependency (now required).
---
 pkgs/by-name/fr/frog/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/frog/package.nix b/pkgs/by-name/fr/frog/package.nix
index e2ef0647f8fb..367a1b0689cf 100644
--- a/pkgs/by-name/fr/frog/package.nix
+++ b/pkgs/by-name/fr/frog/package.nix
@@ -11,7 +11,8 @@
   pkg-config,
   autoconf-archive,
   libxml2,
-  icu60,
+  icu,
+  libexttextcat,
   ticcutils,
   timbl,
   mbt,
@@ -22,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frog";
-  version = "0.13.7";
+  version = "0.34";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "frog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-khc2uZ/dOtWPTnt/ZD6ILxD386MaZt6fsvNTWTCbs+c=";
+    hash = "sha256-+oao0aOhXAnXnWbfZXcCzBFER8Q8TaYciAVQHlZ1D+E=";
   };
 
   nativeBuildInputs = [
@@ -41,7 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     autoconf-archive
     libxml2
-    icu60
+    icu
+    libexttextcat
     ticcutils
     timbl
     mbt
