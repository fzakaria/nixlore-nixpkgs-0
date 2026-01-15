From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_52/99]_lix=5F2=5F94:_repair_build_for_mdbook_=E2=89=A5_0?= =?utf-8?q?.5?=
Date: Thu, 15 Jan 2026 23:04:45 +0000
Message-ID: <480510.patch.978725b29ecb@nixpkgs.nixlore.dev>
In-Reply-To: <480510@nixpkgs.nixlore.dev>
References: <480510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480510/commits/978725b29ecb9438982f0a6da5617b99c39de7a4
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, sorry. I dropped the patch in bb29bae6 as a mistake.

Change-Id: If3d7b6b0364e8b203a9c1156930d59b84b169705
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/tools/package-management/lix/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index dcf3f21e07c7..68c40f33e17f 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -35,6 +35,12 @@
   confDir ? "/etc",
 }:
 let
+  lixMdbookPatch = fetchpatch2 {
+    name = "lix-mdbook-0.5-support.patch";
+    url = "https://git.lix.systems/lix-project/lix/commit/54df89f601b3b4502a5c99173c9563495265d7e7.patch";
+    excludes = [ "package.nix" ];
+    hash = "sha256-uu/SIG8fgVVWhsGxmszTPHwe4SQtLgbxdShOMKbeg2w=";
+  };
   makeLixScope =
     {
       attrName,
@@ -191,6 +197,7 @@ lib.makeExtensible (
         };
 
         patches = [
+          lixMdbookPatch
         ];
       };
     };
