From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] python3Packages.llm-perplexity: 2026.2.1 -> 2026.9.1
Date: Wed, 11 Nov 2026 00:14:14 +0000
Message-ID: <586490.patch.959168ee96ba@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/959168ee96baba7a25a6eb6d7e1b71ce567e6d6d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-perplexity/default.nix          | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/llm-perplexity/default.nix b/pkgs/development/python-modules/llm-perplexity/default.nix
index 0529cda07200..9b9731dd3e7c 100644
--- a/pkgs/development/python-modules/llm-perplexity/default.nix
+++ b/pkgs/development/python-modules/llm-perplexity/default.nix
@@ -12,21 +12,20 @@
 
   # tests
   pytestCheckHook,
+  pytest-recording,
   writableTmpDirAsHomeHook,
-  python-dotenv,
-  pillow,
   llm-perplexity,
 }:
 buildPythonPackage rec {
   pname = "llm-perplexity";
-  version = "2026.2.1";
+  version = "2026.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hex";
     repo = "llm-perplexity";
     tag = version;
-    hash = "sha256-fZrIKIAGXaMwBq2njtqSUcgRHIbr0ajjx6mECoguFm0=";
+    hash = "sha256-fHR67oaDSuTkRIpUrnLFuoHr1YZcikFEcq+8RmgVxnE=";
   };
 
   build-system = [ setuptools ];
@@ -38,9 +37,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-recording
     writableTmpDirAsHomeHook
-    python-dotenv
-    pillow
   ];
 
   pythonImportsCheck = [ "llm_perplexity" ];
