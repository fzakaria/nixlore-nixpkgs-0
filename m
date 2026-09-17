From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/40] python3Packages.llm-anthropic: 0.25.1 -> 0.28
Date: Thu, 17 Sep 2026 21:42:12 +0000
Message-ID: <564353.patch.fd7250584377@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/fd7250584377f8a8278f22661a52c6808a39204f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/llm-anthropic/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
index 16bac373b596..06484e65aec6 100644
--- a/pkgs/development/python-modules/llm-anthropic/default.nix
+++ b/pkgs/development/python-modules/llm-anthropic/default.nix
@@ -3,10 +3,10 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  json-schema-to-pydantic,
   llm,
   llm-anthropic,
   anthropic,
+  inline-snapshot,
   pytestCheckHook,
   pytest-asyncio,
   pytest-recording,
@@ -15,14 +15,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llm-anthropic";
-  version = "0.25.1";
+  version = "0.28";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "llm-anthropic";
     tag = finalAttrs.version;
-    hash = "sha256-b9XnPxKDGsiy20Me70sYrkMVO36OF3EwWOHLyEd5z4E=";
+    hash = "sha256-VfolA3CLil50Cad7DzLlr2LbpI8W4YJ502YoWeqbsW4=";
   };
 
   build-system = [
@@ -31,11 +32,11 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     anthropic
-    json-schema-to-pydantic
     llm
   ];
 
   nativeCheckInputs = [
+    inline-snapshot
     pytestCheckHook
     pytest-asyncio
     pytest-recording
