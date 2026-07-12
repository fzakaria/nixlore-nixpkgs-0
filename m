From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.androguard: 4.1.3 -> 4.1.4
Date: Sun, 12 Jul 2026 11:42:27 +0000
Message-ID: <541022.patch.d4a0a49358b2@nixpkgs.nixlore.dev>
In-Reply-To: <541022@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022/commits/d4a0a49358b2cff96fa9d36a153705f592c40765
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop stale oscrypto and NetworkX optional dependencies that are not declared or used by androguard. Frida and matplotlib became optional upstream in 4.1.4.

This also avoids unnecessarily pulling pygraphviz into the dependency closure.

Assisted-by: OpenAI Codex, GPT-5
---
 .../python-modules/androguard/default.nix            | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/androguard/default.nix b/pkgs/development/python-modules/androguard/default.nix
index 72e71b9247b8..b4a98fe3e59f 100644
--- a/pkgs/development/python-modules/androguard/default.nix
+++ b/pkgs/development/python-modules/androguard/default.nix
@@ -10,16 +10,13 @@
   colorama,
   cryptography,
   dataset,
-  frida-python,
   loguru,
-  matplotlib,
   asn1crypto,
   click,
   mutf8,
   pyyaml,
   pydot,
   ipython,
-  oscrypto,
   pyqt5,
   pytestCheckHook,
   python-magic,
@@ -35,14 +32,14 @@ assert lib.warnIf (!doCheck) "python3Packages.androguard: doCheck is deprecated"
 
 buildPythonPackage rec {
   pname = "androguard";
-  version = "4.1.3";
+  version = "4.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "androguard";
     owner = "androguard";
     tag = "v${version}";
-    sha256 = "sha256-qz6x7UgYXal1DbQGzi4iKnSGEn873rKibKme/pF7tLk=";
+    hash = "sha256-WajRUquDEzs0NanOLpb0gxnreqM8Jm/SxI2LYEifWxg=";
   };
 
   build-system = [
@@ -58,20 +55,15 @@ buildPythonPackage rec {
     colorama
     cryptography
     dataset
-    frida-python
     ipython
     loguru
     lxml
-    matplotlib
     mutf8
     networkx
-    oscrypto
     pydot
     pygments
     pyyaml
   ]
-  ++ networkx.optional-dependencies.default
-  ++ networkx.optional-dependencies.extra
   ++ lib.optionals withGui [
     pyqt5
   ];
