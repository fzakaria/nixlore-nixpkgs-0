From: "Dave Walker" <dave@daviey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argtable: 3.2.2 -> 3.3.1
Date: Thu, 09 Oct 2025 10:19:51 +0000
Message-ID: <450237.patch.f35a9674d132@nixpkgs.nixlore.dev>
In-Reply-To: <450237@nixpkgs.nixlore.dev>
References: <450237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450237/commits/f35a9674d132804953caab16848671d9d9471aa0
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CMake 4 compatibility issue. The upstream PR that fixes this was
included in v3.3.1 released on June 22, 2025.

Upstream PR: https://github.com/argtable/argtable3/pull/109

Also fixes broken paths in the .pc file that were introduced in the new
version.

Fixes: #450223
Signed-off-by: Dave Walker <dave@daviey.com>
---
 pkgs/by-name/ar/argtable/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/argtable/package.nix b/pkgs/by-name/ar/argtable/package.nix
index 68b6d12d3891..c367ef15e547 100644
--- a/pkgs/by-name/ar/argtable/package.nix
+++ b/pkgs/by-name/ar/argtable/package.nix
@@ -7,14 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "argtable";
-  version = "3.2.2";
-  srcVersion = "v${finalAttrs.version}.f25c624";
+  version = "3.3.1";
 
   src = fetchFromGitHub {
     owner = "argtable";
     repo = "argtable3";
-    rev = finalAttrs.srcVersion;
-    hash = "sha256-X89xFLDs6NEgjzzwy8kplvTgukQd/CV3Xa9A3JXecf4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IW4pqOHKjwxQEmv/V40kIRLin+bQE6PAlfJemFgi5bQ=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -27,6 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs tools/build
   '';
 
+  postInstall = ''
+    # Fix broken paths in .pc file
+    substituteInPlace $out/lib/pkgconfig/argtable3.pc \
+      --replace-fail '//nix' '/nix'
+  '';
+
   meta = {
     homepage = "https://github.com/argtable/argtable3";
     description = "Single-file, ANSI C command-line parsing library";
