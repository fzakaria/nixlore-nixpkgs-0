From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nad-receiver: 0.3.0 -> 0.4.0
Date: Tue, 04 Aug 2026 22:37:30 +0000
Message-ID: <549322.patch.73948d323b2a@nixpkgs.nixlore.dev>
In-Reply-To: <549322@nixpkgs.nixlore.dev>
References: <549322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549322/commits/73948d323b2a21b4742cc3ef8ed24a2dbeb39df3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/joopert/nad_receiver/releases/tag/0.4.0
---
 .../python-modules/nad-receiver/default.nix           | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nad-receiver/default.nix b/pkgs/development/python-modules/nad-receiver/default.nix
index 685e39314421..8ad41f04bea2 100644
--- a/pkgs/development/python-modules/nad-receiver/default.nix
+++ b/pkgs/development/python-modules/nad-receiver/default.nix
@@ -6,24 +6,27 @@
   pytestCheckHook,
   pythonAtLeast,
   setuptools,
-  standard-telnetlib,
+  telnetlib3,
 }:
 
 buildPythonPackage rec {
   pname = "nad-receiver";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joopert";
     repo = "nad_receiver";
     tag = version;
-    hash = "sha256-jRMk/yMA48ei+g/33+mMYwfwixaKTMYcU/z/VOoJbvY=";
+    hash = "sha256-CViZZCX/3s/ZbRoJN3VfpG2Nt70eNnaN7k9nD1glfRE=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ pyserial ] ++ lib.optionals (pythonAtLeast "3.13") [ standard-telnetlib ];
+  dependencies = [
+    pyserial
+    telnetlib3
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
