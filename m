From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pentestgpt: unstable-2023-06-27 -> 1.0.0
Date: Sun, 25 Jan 2026 15:51:00 +0000
Message-ID: <483672.patch.49519cc7b6fe@nixpkgs.nixlore.dev>
In-Reply-To: <483672@nixpkgs.nixlore.dev>
References: <483672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483672/commits/49519cc7b6fe182408f9bc7d4c4d6f71b0478687
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GreyDGL/PentestGPT/releases/tag/v1.0.0
---
 pkgs/by-name/pe/pentestgpt/package.nix | 45 +++++++++-----------------
 1 file changed, 15 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/pe/pentestgpt/package.nix b/pkgs/by-name/pe/pentestgpt/package.nix
index 77f339398c32..80bc4af36feb 100644
--- a/pkgs/by-name/pe/pentestgpt/package.nix
+++ b/pkgs/by-name/pe/pentestgpt/package.nix
@@ -4,56 +4,41 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "pentestgpt";
-  version = "unstable-2023-06-27";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GreyDGL";
     repo = "PentestGPT";
-    rev = "e63a91f466a035e036827e8f492bc47c5c1135af";
-    hash = "sha256-m0R/kMmbr5Ixuqvw6ZRoaAGCnI3j86Iwk4+TYqv0WbU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DSjFrl3/vd/lCBWCuGsxYRhDJPWkq249C8g1XBnfKXw=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
-
-  pythonRelaxDeps = [ "playwright" ];
-  pythonRemoveDeps = [
-    "beautifulsoup4"
-    "black"
-    "pytest"
-  ];
+  build-system = with python3.pkgs; [ hatchling ];
 
   dependencies = with python3.pkgs; [
-    beautifulsoup4
-    colorama
-    google
-    langchain
-    loguru
-    openai
-    playwright
-    prompt-toolkit
-    pycookiecheat
-    pyyaml
-    requests
+    anthropic
+    claude-agent-sdk
+    langfuse
+    pydantic
+    pydantic-settings
+    python-dotenv
     rich
-    sqlmap
-    tiktoken
+    textual
   ];
 
   # Tests require network access
   doCheck = false;
 
-  pythonImportsCheck = [
-    "pentestgpt"
-  ];
+  pythonImportsCheck = [ "pentestgpt" ];
 
   meta = {
     description = "GPT-empowered penetration testing tool";
     homepage = "https://github.com/GreyDGL/PentestGPT";
-    changelog = "https://github.com/GreyDGL/PentestGPT/releases/tag/v${version}";
+    changelog = "https://github.com/GreyDGL/PentestGPT/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
