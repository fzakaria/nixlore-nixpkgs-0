From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-utils: set pname instead of name
Date: Mon, 26 Jan 2026 09:52:20 +0000
Message-ID: <483926.patch.322cbc620fc1@nixpkgs.nixlore.dev>
In-Reply-To: <483926@nixpkgs.nixlore.dev>
References: <483926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483926/commits/322cbc620fc1b3d298fdc9c9737991ca64932b7a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreboot-utils/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index 6a2951c56aa9..79909f09742f 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -206,14 +206,13 @@ let
 in
 utils
 // {
-  coreboot-utils =
-    (buildEnv {
-      name = "coreboot-utils-${version}";
-      paths = lib.filter (lib.meta.availableOn stdenv.hostPlatform) (lib.attrValues utils);
-      postBuild = "rm -rf $out/sbin";
-    })
-    // {
+  coreboot-utils = (
+    buildEnv {
+      pname = "coreboot-utils";
       inherit version;
       meta = commonMeta;
-    };
+      paths = lib.filter (lib.meta.availableOn stdenv.hostPlatform) (lib.attrValues utils);
+      postBuild = "rm -rf $out/sbin";
+    }
+  );
 }
