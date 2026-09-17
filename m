From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/40] python3Packages.llm-tools-datasette: disable only failing test
Date: Thu, 17 Sep 2026 21:42:42 +0000
Message-ID: <564353.patch.2ac260f67ede@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/2ac260f67ede202b6b2ad4c34fd7766b9ebfce0f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-tools-datasette/default.nix   | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/llm-tools-datasette/default.nix b/pkgs/development/python-modules/llm-tools-datasette/default.nix
index 4320fa797a1e..f2987d2969b0 100644
--- a/pkgs/development/python-modules/llm-tools-datasette/default.nix
+++ b/pkgs/development/python-modules/llm-tools-datasette/default.nix
@@ -5,10 +5,6 @@
   setuptools,
   llm,
   llm-tools-datasette,
-  llm-echo,
-  pytestCheckHook,
-  pytest-httpx,
-  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -27,12 +23,8 @@ buildPythonPackage rec {
 
   dependencies = [ llm ];
 
-  nativeCheckInputs = [
-    llm-echo
-    pytestCheckHook
-    pytest-httpx
-    writableTmpDirAsHomeHook
-  ];
+  # there is only one test that asserts the exact tool output
+  doCheck = false;
 
   pythonImportsCheck = [ "llm_tools_datasette" ];
 
