From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: 4.6.1-stable -> 4.6.2-stable
Date: Thu, 02 Apr 2026 16:56:05 +0000
Message-ID: <506062.patch.dbb6716c9373@nixpkgs.nixlore.dev>
In-Reply-To: <506062@nixpkgs.nixlore.dev>
References: <506062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506062/commits/dbb6716c93732364ae58bd26f5cdd4c4d73eadd9
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/godotengine/godot/releases/tag/4.6.2-stable

https://godotengine.org/article/maintenance-release-godot-4-6-2/

https://godotengine.github.io/godot-interactive-changelog/#4.6.2
---
 pkgs/development/tools/godot/4.6/default.nix | 8 ++++----
 pkgs/development/tools/godot/common.nix      | 8 --------
 2 files changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/godot/4.6/default.nix b/pkgs/development/tools/godot/4.6/default.nix
index a0ac2cbb947a..d2a8502b4d4b 100644
--- a/pkgs/development/tools/godot/4.6/default.nix
+++ b/pkgs/development/tools/godot/4.6/default.nix
@@ -1,11 +1,11 @@
 {
-  version = "4.6.1-stable";
-  hash = "sha256-C3AX+Gl6a3nX/k0TP6FYjYCK9AbKmtku+1ilYBu0R74=";
+  version = "4.6.2-stable";
+  hash = "sha256-alAW8i7wRcOsHvq3flYXgW7DPiIlAXxM1zFL87Kri6Y=";
   default = {
-    exportTemplatesHash = "sha256-5tNyr9T9+q6VceteNWivzZbObbmlaSRANBVPrwrGmHU=";
+    exportTemplatesHash = "sha256-lCNm3E4n52hqmdpNPPsbiujT65RE9tghfu8WJFtZnvI=";
   };
   mono = {
-    exportTemplatesHash = "sha256-V5JmHtCJVQNX4OEJVK9pWEa+CjLtdJT6QKAAnjtaPqk=";
+    exportTemplatesHash = "sha256-Ts9y+vdvluAQ0Wbdu+Pw+459+WMygmZqOpr9TuPgDn0=";
     nugetDeps = ./deps.json;
   };
 }
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 063f79920e13..1cfcd31d5996 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -473,14 +473,6 @@ let
           lib.optionals (lib.versionOlder version "4.6") [
             ./Linux-fix-missing-library-with-builtin_glslang-false.patch
           ]
-          ++ lib.optionals (lib.versionAtLeast version "4.6") [
-            # https://github.com/godotengine/godot/pull/115450
-            (fetchpatch {
-              name = "fix-tls-handshake-fail-preventing-assetlib-use.patch";
-              url = "https://github.com/godotengine/godot/commit/29acd734c71f06268d6ef4715d7df70b14731f48.patch";
-              hash = "sha256-wxkr6jPtutUTG+mYrXoxcDcWIIZghlSJ79XqhFh/0P4=";
-            })
-          ]
           ++ lib.optionals (lib.versionOlder version "4.4") [
             (fetchpatch {
               name = "wayland-header-fix.patch";
