From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lxml-html-clean: 0.4.2 -> 0.4.3
Date: Fri, 03 Oct 2025 00:37:36 +0000
Message-ID: <448103.patch.2df612e10694@nixpkgs.nixlore.dev>
In-Reply-To: <448103@nixpkgs.nixlore.dev>
References: <448103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448103/commits/2df612e10694bdf999d4e040c6f330820f5716b3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fedora-python/lxml_html_clean/blob/0.4.3/CHANGES.rst
---
 .../lxml-html-clean/default.nix               | 20 ++-----------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/lxml-html-clean/default.nix b/pkgs/development/python-modules/lxml-html-clean/default.nix
index 07fbef60093a..12de281f9a14 100644
--- a/pkgs/development/python-modules/lxml-html-clean/default.nix
+++ b/pkgs/development/python-modules/lxml-html-clean/default.nix
@@ -9,32 +9,16 @@
 
 buildPythonPackage rec {
   pname = "lxml-html-clean";
-  version = "0.4.2";
+  version = "0.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fedora-python";
     repo = "lxml_html_clean";
     tag = version;
-    hash = "sha256-KGUFRbcaeDcX2jyoyyZMZsVTbN+h8uy+ugcritkZe38=";
+    hash = "sha256-pMZgECts7QqddI76EHnEDhQ0IoR/yioQXTqcg1npCOA=";
   };
 
-  # Disable failing snapshot tests (AssertionError)
-  # https://github.com/fedora-python/lxml_html_clean/issues/24
-  # As this derivation must use unittestCheckHook, we cannot use disabledTests
-  postPatch = ''
-    substituteInPlace tests/test_clean.py \
-      --replace-fail \
-        "test_host_whitelist_valid" \
-        "DISABLED_test_host_whitelist_valid" \
-      --replace-fail \
-        "test_host_whitelist_invalid" \
-        "DISABLED_test_host_whitelist_invalid" \
-      --replace-fail \
-        "test_host_whitelist_sneaky_userinfo" \
-        "DISABLED_test_host_whitelist_sneaky_userinfo"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [ lxml ];
