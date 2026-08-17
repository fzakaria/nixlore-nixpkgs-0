From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastp: 1.1.0 -> 1.3.6
Date: Mon, 17 Aug 2026 05:09:35 +0000
Message-ID: <553524.patch.ad44f3d579bf@nixpkgs.nixlore.dev>
In-Reply-To: <553524@nixpkgs.nixlore.dev>
References: <553524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553524/commits/ad44f3d579bf1647b3e5c71990b1225c4eb93036
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactored `fetchFromGithub` to use `tag` instead of `rev` and `hash`
instead of `sha256`
Added new dependency `libhwy`
Added `versionCheckHook`
Added `strictDeps`
---
 pkgs/by-name/fa/fastp/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fastp/package.nix b/pkgs/by-name/fa/fastp/package.nix
index 51796920881d..0f14a3b6bcc4 100644
--- a/pkgs/by-name/fa/fastp/package.nix
+++ b/pkgs/by-name/fa/fastp/package.nix
@@ -4,23 +4,26 @@
   fetchFromGitHub,
   zlib,
   libdeflate,
+  libhwy,
   isa-l,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastp";
-  version = "1.1.0";
+  version = "1.3.6";
 
   src = fetchFromGitHub {
     owner = "OpenGene";
     repo = "fastp";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-0hLq6r/XcYkF1J9LpiQ+qxh5MN4vDTRr5JibnIsq2J0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4qx4enFm9UY2NB68QJOBVx9AGAZuoPqCpnxFDHfKL1E=";
   };
 
   buildInputs = [
     zlib
     libdeflate
+    libhwy
     isa-l
   ];
 
@@ -28,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
     install -D fastp $out/bin/fastp
   '';
 
+  strictDeps = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Ultra-fast all-in-one FASTQ preprocessor";
     mainProgram = "fastp";
