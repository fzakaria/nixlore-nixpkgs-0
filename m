From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lix_2_94: 2.94.1 -> 2.94.2
Date: Mon, 04 May 2026 18:12:30 +0000
Message-ID: <516590.patch.bb29bae64022@nixpkgs.nixlore.dev>
In-Reply-To: <516590@nixpkgs.nixlore.dev>
References: <516590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516590/commits/bb29bae64022085d85bd8f0617a61b44ef0f9b74
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address an exploitable integer overflow leading to privilege escalation.
Read Lix release notes for more details.

Change-Id: I9fac168cdd775ab6e998200f5bb1e585aa5eced4
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/tools/package-management/lix/default.nix | 21 ++-----------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index dc16f7ab3cd4..ab071f5f5da8 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -35,21 +35,6 @@
   confDir ? "/etc",
 }:
 let
-  # Support for mdbook >= 0.5, https://git.lix.systems/lix-project/lix/issues/1051
-  lixMdbookPatch = fetchpatch2 {
-    name = "lix-mdbook-0.5-support.patch";
-    url = "https://git.lix.systems/lix-project/lix/commit/54df89f601b3b4502a5c99173c9563495265d7e7.patch";
-    excludes = [ "package.nix" ];
-    hash = "sha256-uu/SIG8fgVVWhsGxmszTPHwe4SQtLgbxdShOMKbeg2w=";
-  };
-
-  lixLowdown30Patch = fetchpatch {
-    name = "lix-lowdown-3.0-support.patch";
-    url = "https://git.lix.systems/lix-project/lix/commit/af0390c27bdc401ece8f8192cb3024f0ff08e977.patch";
-    excludes = [ "flake.nix" ];
-    hash = "sha256-ZBkbgeZ/D7H2teX8bPy5NEG1aXbQVksTDV3aVBZdRPM=";
-  };
-
   makeLixScope =
     {
       attrName,
@@ -189,14 +174,14 @@ lib.makeExtensible (
       attrName = "lix_2_94";
 
       lix-args = rec {
-        version = "2.94.1";
+        version = "2.94.2";
 
         src = fetchFromGitea {
           domain = "git.lix.systems";
           owner = "lix-project";
           repo = "lix";
           rev = version;
-          hash = "sha256-+VJmizrdZPygtffgS/yfMb4PkZUUK5JmyGGzn0GPsKc=";
+          hash = "sha256-Nmqsl/YCnBW5U3TUfFWHGVUbyS2/Ll655BAE3qZilC4=";
         };
 
         cargoDeps = rustPlatform.fetchCargoVendor {
@@ -206,8 +191,6 @@ lib.makeExtensible (
         };
 
         patches = [
-          lixMdbookPatch
-          lixLowdown30Patch
         ];
       };
     };
