From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fahclient: 8.5.3 -> 8.5.6
Date: Sun, 31 May 2026 13:03:55 +0000
Message-ID: <526358.patch.82e8d81147f9@nixpkgs.nixlore.dev>
In-Reply-To: <526358@nixpkgs.nixlore.dev>
References: <526358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526358/commits/82e8d81147f9cc8921750e2fb5811830a557493a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fahclient/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fa/fahclient/package.nix b/pkgs/by-name/fa/fahclient/package.nix
index 3d5ffd2a41d4..507294632b58 100644
--- a/pkgs/by-name/fa/fahclient/package.nix
+++ b/pkgs/by-name/fa/fahclient/package.nix
@@ -6,7 +6,7 @@
   openssl,
   re2,
   libevent,
-  git,
+  gitMinimal,
   versionCheckHook,
   zlib,
   expat,
@@ -16,30 +16,32 @@
 }:
 let
   pname = "fah-client";
-  version = "8.5.3";
+  version = "8.5.6";
 
   cbangSrc = fetchFromGitHub {
     owner = "cauldrondevelopmentllc";
     repo = "cbang";
     tag = "bastet-v${version}";
-    hash = "sha256-RU13qT9UQ1uNsRNBaEGSWTgNmE3f72veabl2OmKK6Z0=";
+    hash = "sha256-oh3q/gmAKx8BHoaw6Dxkd0GoxYyJ6is8uCKcivQVv2g=";
   };
 
   fah-client = stdenv.mkDerivation {
     inherit pname version;
+    __structuredAttrs = true;
+    strictDeps = true;
 
     src = fetchFromGitHub {
       owner = "FoldingAtHome";
       repo = "fah-client-bastet";
       tag = "v${version}";
-      hash = "sha256-PBguylWnYU5iTzrjWA1B5Iwb57JpoWGPSpjgNJP3aoI=";
+      hash = "sha256-B5h2eXSCvYG5juNkBRBh+KUsm26O9JTI1S7yKkHgZ7c=";
     };
 
     nativeBuildInputs = [
-      scons
-      re2
+      gitMinimal
       libevent
-      git
+      re2
+      scons
     ];
 
     buildInputs = [ openssl ];
