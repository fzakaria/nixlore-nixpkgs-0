From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: fix self-reference of mariadb
Date: Thu, 12 Mar 2026 04:24:16 +0000
Message-ID: <499144.patch.60e2da3040e9@nixpkgs.nixlore.dev>
In-Reply-To: <499144@nixpkgs.nixlore.dev>
References: <499144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499144/commits/60e2da3040e9f21e0cc10eee6e86a2805527ff32
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3a33cc4b07d9a8d6e98d67b8c490a0688c31b82)
---
 nixos/tests/open-webui.nix             | 11 ++++++++++-
 pkgs/by-name/op/open-webui/package.nix |  8 ++++----
 2 files changed, 14 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/open-webui.nix b/nixos/tests/open-webui.nix
index 91cd52843c11..30af530c9f24 100644
--- a/nixos/tests/open-webui.nix
+++ b/nixos/tests/open-webui.nix
@@ -1,4 +1,9 @@
-{ config, lib, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
   mainPort = "8080";
   webuiName = "NixOS Test";
@@ -16,6 +21,10 @@ in
         services.open-webui = {
           enable = true;
           host = "";
+          # Use package with all optional dependencies to ensure they are buildable
+          package = pkgs.open-webui.overridePythonAttrs (old: {
+            dependencies = old.dependencies ++ pkgs.open-webui.optional-dependencies.all;
+          });
           environment = {
             # Requires network connection
             RAG_EMBEDDING_MODEL = "";
diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 35d7ef7abb35..07de8e43eb51 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -203,7 +203,7 @@ python3Packages.buildPythonApplication rec {
     ];
 
     mariadb = [
-      mariadb
+      python3Packages.mariadb
     ];
 
     all = [
@@ -212,7 +212,6 @@ python3Packages.buildPythonApplication rec {
       elasticsearch
       firecrawl-py
       gcp-storage-emulator
-      mariadb
       moto
       oracledb
       pinecone-client
@@ -222,8 +221,9 @@ python3Packages.buildPythonApplication rec {
       qdrant-client
       weaviate-client
     ]
-    ++ moto.optional-dependencies.s3
-    ++ postgres;
+    ++ mariadb
+    ++ postgres
+    ++ moto.optional-dependencies.s3;
   };
 
   pythonImportsCheck = [ "open_webui" ];
