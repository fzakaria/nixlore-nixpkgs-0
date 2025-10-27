From: "Thomas Gerbet" <thomas.gerbet@enalean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdxgen: 11.0.3 -> 11.10.0
Date: Mon, 27 Oct 2025 12:52:56 +0000
Message-ID: <456196.patch.66b13829ca70@nixpkgs.nixlore.dev>
In-Reply-To: <456196@nixpkgs.nixlore.dev>
References: <456196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456196/commits/66b13829ca7093ad817cc5ed4a0bf095a7176e1b
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://github.com/CycloneDX/cdxgen/releases/tag/v11.10.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.9.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.8.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.7.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.6.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.5.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.4.4
https://github.com/CycloneDX/cdxgen/releases/tag/v11.4.3
https://github.com/CycloneDX/cdxgen/releases/tag/v11.4.2
https://github.com/CycloneDX/cdxgen/releases/tag/v11.4.1
https://github.com/CycloneDX/cdxgen/releases/tag/v11.4.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.3.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.2.0
https://github.com/CycloneDX/cdxgen/releases/tag/v11.1.0
---
 pkgs/by-name/cd/cdxgen/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index d695a0b1d238..ff0f443c234a 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -5,7 +5,7 @@
   makeWrapper,
   node-gyp,
   nodejs,
-  pnpm_9,
+  pnpm_10,
   python3,
   stdenv,
   xcbuild,
@@ -13,20 +13,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdxgen";
-  version = "11.0.3";
+  version = "11.10.0";
 
   src = fetchFromGitHub {
     owner = "CycloneDX";
     repo = "cdxgen";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-H83HEiBdXBIhSR18EtYcQey6aXy8URSjpeNVEs3UBm8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RmgR6OfNrZUYFyn36zTHERIHlzszaFqTX8b4Rf2TF/U=";
   };
 
   nativeBuildInputs = [
     makeWrapper
     nodejs
     node-gyp # required for sqlite3 bindings
-    pnpm_9.configHook
+    pnpm_10.configHook
     python3 # required for sqlite3 bindings
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin [
@@ -34,10 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
     cctools.libtool
   ];
 
-  pnpmDeps = pnpm_9.fetchDeps {
+  pnpmDeps = pnpm_10.fetchDeps {
     inherit (finalAttrs) pname version src;
-    fetcherVersion = 1;
-    hash = "sha256-7NrDYd4H0cPQs8w4lWlB0BhqcYZVo6/9zf0ujPjBzsE=";
+    fetcherVersion = 2;
+    hash = "sha256-o5pNgn+ZqaEfsWO97jXkRyPH+0pffR6TBZcF6nApWVg=";
   };
 
   buildPhase = ''
