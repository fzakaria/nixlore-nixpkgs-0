From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yajl: enable strictDeps, enable structuredAttrs
Date: Wed, 09 Dec 2026 21:45:01 +0000
Message-ID: <600035.patch.21f2f02fa7b5@nixpkgs.nixlore.dev>
In-Reply-To: <600035@nixpkgs.nixlore.dev>
References: <600035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600035/commits/21f2f02fa7b5828e6567b9eda5f28ce930d890bf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yajl/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ya/yajl/package.nix b/pkgs/by-name/ya/yajl/package.nix
index 64db3c9a4796..4e259366d7b7 100644
--- a/pkgs/by-name/ya/yajl/package.nix
+++ b/pkgs/by-name/ya/yajl/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   nativeCheckInputs = [ which ];
 
+  strictDeps = true;
+
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
@@ -41,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput bin "''${!outputBin}"
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Yet Another JSON Library";
     longDescription = ''
