From: "secufoe" <135814375+secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.websockets: use pytestCheckHook to actually disable tests
Date: Fri, 10 Jul 2026 13:29:22 +0000
Message-ID: <540345.patch.5e93a27b1e1a@nixpkgs.nixlore.dev>
In-Reply-To: <540345@nixpkgs.nixlore.dev>
References: <540345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540345/commits/5e93a27b1e1aa953191bbdaa5b810af73c59e062
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/websockets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
index f3b488e7302c..9d6479d558de 100644
--- a/pkgs/development/python-modules/websockets/default.nix
+++ b/pkgs/development/python-modules/websockets/default.nix
@@ -3,8 +3,8 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  unittestCheckHook,
   pyprojectVersionPatchHook,
+  pytestCheckHook,
   pythonAtLeast,
   setuptools,
   werkzeug,
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    unittestCheckHook
+    pytestCheckHook
     werkzeug
   ];
 
