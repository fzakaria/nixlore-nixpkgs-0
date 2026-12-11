From: "Nivalux" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.huggingface-hub: 2.4.0 -> 2.7.0
Date: Fri, 11 Dec 2026 09:44:24 +0000
Message-ID: <600710.patch.1d2806f23b2a@nixpkgs.nixlore.dev>
In-Reply-To: <600710@nixpkgs.nixlore.dev>
References: <600710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600710/commits/1d2806f23b2a242826f3cd8c72e82f7db31d1e7f
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (qwen3.8-fn-gufo-mtp)
---
 .../python-modules/huggingface-hub/default.nix       | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index 91c63e2727c8..eb37d47cafa7 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -22,7 +22,6 @@
   torch,
   safetensors,
   # fastai
-  toml,
   fastai,
   fastcore,
   # gradio
@@ -35,6 +34,9 @@
   # mcp
   mcp,
 
+  # passthru
+  nix-update-script,
+
   # tests
   versionCheckHook,
   writableTmpDirAsHomeHook,
@@ -42,14 +44,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "huggingface-hub";
-  version = "2.4.0";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "huggingface_hub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EbKvIHuUUUcA24dfB4pFJlrAo6Q4WCIPbJps/KUZxXY=";
+    hash = "sha256-2cojXJ+PnZuazQ/IgPOZJZwxUzZbIYZSwaGHZ1PS5c0=";
   };
 
   build-system = [ setuptools ];
@@ -70,7 +72,6 @@ buildPythonPackage (finalAttrs: {
     all = [
     ];
     fastai = [
-      toml
       fastai
       fastcore
     ];
@@ -108,6 +109,9 @@ buildPythonPackage (finalAttrs: {
   passthru = {
     # bulk updater uses wrong tag
     skipBulkUpdate = true;
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=^v([0-9]+(?:\\.[0-9]+)+)$" ];
+    };
   };
 
   meta = {
