From: "ZeHuaJun" <zehuajun@zehuajun.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lark-cli: add updateScript
Date: Wed, 01 Jul 2026 13:06:38 +0000
Message-ID: <537416.patch.441c65f443dc@nixpkgs.nixlore.dev>
In-Reply-To: <537416@nixpkgs.nixlore.dev>
References: <537416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537416/commits/441c65f443dcd2fd0d3a542e64062f84b8f456e0
X-GitHub-Login: zehuajun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: wrvsrx <wrvsrx@outlook.com>
---
 pkgs/by-name/la/lark-cli/package.nix | 43 +++++++++++++++-------------
 1 file changed, 23 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/la/lark-cli/package.nix b/pkgs/by-name/la/lark-cli/package.nix
index e485d848a2e1..f857827a96f1 100644
--- a/pkgs/by-name/la/lark-cli/package.nix
+++ b/pkgs/by-name/la/lark-cli/package.nix
@@ -3,9 +3,9 @@
   buildGoModule,
   fetchFromGitHub,
   fetchurl,
-  runCommand,
   jq,
   testers,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -25,26 +25,19 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
-  postPatch =
-    let
-      metaDataRaw = fetchurl {
-        name = "meta_dataraw.json";
-        url = "https://web.archive.org/web/20260626061256/https://open.feishu.cn/api/tools/open/api_definition?protocol=meta&client_version=v${finalAttrs.version}";
-        hash = "sha256-W6KOtDW6gkZIqGa0A5QL0rVjVkRjM+gwW4S3AddPN1M=";
-      };
-
-      metaData =
-        runCommand "meta_data.json"
-          {
-            nativeBuildInputs = [ jq ];
-          }
-          ''
-            jq '.data' ${metaDataRaw} > $out
-          '';
-    in
-    ''
-      cp ${metaData} internal/registry/meta_data.json
+  metaData = fetchurl {
+    name = "meta_data.json";
+    url = "https://open.feishu.cn/api/tools/open/api_definition?protocol=meta&client_version=v${finalAttrs.version}";
+    hash = "sha256-ihPrq/VzFIBnlrKxE2762NpQZzBRk7ylM3Mvg0iJfCE=";
+    postFetch = ''
+      ${lib.getExe jq} -S ".data" "$out" > normalized
+      mv normalized "$out"
     '';
+  };
+
+  postPatch = ''
+    cp ${finalAttrs.metaData} internal/registry/meta_data.json
+  '';
 
   postInstall = ''
     mv $out/bin/cli $out/bin/lark-cli
@@ -57,6 +50,16 @@ buildGoModule (finalAttrs: {
     "-X github.com/larksuite/cli/internal/build.Date=2026-06-01"
   ];
 
+  passthru = {
+    inherit (finalAttrs) metaData;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--custom-dep"
+        "metaData"
+      ];
+    };
+  };
+
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
     command = "lark-cli --version";
