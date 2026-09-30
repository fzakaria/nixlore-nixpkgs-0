From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib/tests: adjust maintainer-module options to make maintainers test pass
Date: Wed, 30 Sep 2026 16:57:13 +0000
Message-ID: <568731.patch.df7bfe4c775f@nixpkgs.nixlore.dev>
In-Reply-To: <568731@nixpkgs.nixlore.dev>
References: <568731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568731/commits/df7bfe4c775fb2d428950b28309bf5612508c660
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/maintainer-module.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/lib/tests/maintainer-module.nix b/lib/tests/maintainer-module.nix
index b4d01b837dc3..f8feebb10ca2 100644
--- a/lib/tests/maintainer-module.nix
+++ b/lib/tests/maintainer-module.nix
@@ -1,9 +1,7 @@
 { lib, ... }:
 let
   inherit (lib) types;
-in
-{
-  options = {
+  baseDataOptions = {
     name = lib.mkOption {
       type = types.str;
     };
@@ -30,4 +28,22 @@ in
       default = [ ];
     };
   };
+  affiliationOptions = baseDataOptions // {
+    fallbackMaintainers = lib.mkOption {
+      type = types.listOf (types.submodule { options = baseDataOptions; });
+      default = [ ];
+    };
+    contactUnresponsive = lib.mkOption {
+      type = types.nullOr types.str;
+      default = null;
+    };
+  };
+in
+{
+  options = baseDataOptions // {
+    affiliation = lib.mkOption {
+      type = types.attrsOf (types.submodule { options = affiliationOptions; });
+      default = { };
+    };
+  };
 }
