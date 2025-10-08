From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] ucto: 0.9.6 -> 0.35
Date: Wed, 08 Oct 2025 18:49:11 +0000
Message-ID: <450024.patch.3c9968fa7ba4@nixpkgs.nixlore.dev>
In-Reply-To: <450024@nixpkgs.nixlore.dev>
References: <450024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450024/commits/3c9968fa7ba4dab89e6b565cb598cfddb7c6f873
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace icu60 with icu.
Add libexttextcat dependency (now required).
---
 pkgs/by-name/uc/ucto/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/uc/ucto/package.nix b/pkgs/by-name/uc/ucto/package.nix
index 69582342d2b3..297c054c1e03 100644
--- a/pkgs/by-name/uc/ucto/package.nix
+++ b/pkgs/by-name/uc/ucto/package.nix
@@ -8,9 +8,10 @@
   pkg-config,
   autoconf-archive,
   libxml2,
-  icu60,
+  icu,
   bzip2,
   libtar,
+  libexttextcat,
   ticcutils,
   libfolia,
   uctodata,
@@ -19,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ucto";
-  version = "0.9.6";
+  version = "0.35";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "ucto";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DFQ4ePE3n3zg0mrqUNHzE3Hi81n1IurYjhh6YVAghEE=";
+    hash = "sha256-DaLoq+FBNZG4J+h9fRh9HHl2TKVXUTrt9RAzwmv6lIc=";
   };
 
   nativeBuildInputs = [
@@ -36,13 +37,13 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     libtool
     autoconf-archive
-    icu60
+    icu
     libtar
     libxml2
+    libexttextcat
     ticcutils
     libfolia
     uctodata
-    # TODO textcat from libreoffice? Pulls in X11 dependencies?
   ];
 
   postInstall = ''
