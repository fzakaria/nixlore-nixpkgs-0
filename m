From: "Adam Perkowski" <adas1per@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julec: 0.1.5 -> 0.1.6
Date: Wed, 06 Aug 2025 11:44:14 +0000
Message-ID: <431434.patch.12ddbf27382d@nixpkgs.nixlore.dev>
In-Reply-To: <431434@nixpkgs.nixlore.dev>
References: <431434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431434/commits/12ddbf27382d9d15038be510835f01d4ce7400ab
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Adam Perkowski <adas1per@protonmail.com>
---
 pkgs/by-name/ju/julec/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ju/julec/package.nix b/pkgs/by-name/ju/julec/package.nix
index 598e616c7649..27a007a791ee 100644
--- a/pkgs/by-name/ju/julec/package.nix
+++ b/pkgs/by-name/ju/julec/package.nix
@@ -21,23 +21,23 @@ let
 in
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "julec";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "julelang";
     repo = "jule";
     tag = "jule${finalAttrs.version}";
     name = "jule-${finalAttrs.version}";
-    hash = "sha256-gFlca9XdRNv2CI3jfMiWejcmGGzabP0VGs4vlvFs72o=";
+    hash = "sha256-y4v8FdQkB5Si3SYkchFG9fAU4ZhabAMcPkDcLEWW+6k=";
   };
 
   irSrc = fetchFromGitHub {
     owner = "julelang";
     repo = "julec-ir";
     # revision determined by the upstream commit hash in julec-ir/README.md
-    rev = "4a3bf4fc84b53aa607855df6635d95d3e310f7ad";
+    rev = "aebbd12c0f89f6a04f856f3e23d5ea39741c3e0f";
     name = "jule-ir-${finalAttrs.version}";
-    hash = "sha256-Wl5AYRGYcQpj/R9nynxNC5r1HK1EmImwkLokdZfp9sE=";
+    hash = "sha256-7eDOYMmCEfW+0zZpESY1+ql3hWZZ/Q75lKT0nBQPktE=";
   };
 
   dontConfigure = true;
@@ -65,6 +65,10 @@ clangStdenv.mkDerivation (finalAttrs: {
       -Wno-everything \
       -fwrapv \
       -ffloat-store \
+      -fno-fast-math \
+      -fno-rounding-math \
+      -ffp-contract=fast \
+      -fexcess-precision=standard \
       -DNDEBUG \
       -fomit-frame-pointer \
       -fno-strict-aliasing \
