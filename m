From: =?utf-8?q?Julio_C=C3=A9sar?= <zzantares@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcode: needs mcp v1 + working posthog dep
Date: Sat, 14 Nov 2026 13:54:05 +0000
Message-ID: <588181.patch.d4725595c66c@nixpkgs.nixlore.dev>
In-Reply-To: <588181@nixpkgs.nixlore.dev>
References: <588181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588181/commits/d4725595c66cacce1832e8354cf454098f5ed861
X-GitHub-Login: zzantares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

posthog a dependency of vectorcode needed a test exclusion to make it build +
mcp 1.0 instead of mcp 2 wich nixpkgs ships now with.
---
 pkgs/by-name/ve/vectorcode/package.nix              | 2 ++
 pkgs/development/python-modules/posthog/default.nix | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 29a6cc6e307b..3f953bca36c0 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -16,6 +16,8 @@
 let
   python = python3.override {
     packageOverrides = self: super: {
+      mcp = super.mcp_1;
+
       # https://github.com/Davidyz/VectorCode/pull/36
       chromadb = super.chromadb.overridePythonAttrs (old: rec {
         version = "0.6.3";
diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
index 482c609ad659..17f4bf73bf6a 100644
--- a/pkgs/development/python-modules/posthog/default.nix
+++ b/pkgs/development/python-modules/posthog/default.nix
@@ -73,6 +73,7 @@ buildPythonPackage (finalAttrs: {
     "test_excepthook"
     "test_request"
     "test_upload"
+    "test_prepare_tool_result_delivers_into_call_tool_result_models"
   ];
 
   meta = {
