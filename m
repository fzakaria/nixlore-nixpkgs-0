From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/47] python3Packages.fake-useragent: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:16 +0000
Message-ID: <481668.patch.fcca61225527@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/fcca61225527213c74b885088c5105604aab5b1e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fake-useragent/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/fake-useragent/default.nix b/pkgs/development/python-modules/fake-useragent/default.nix
index 83aa273913f4..01ac7b15e79d 100644
--- a/pkgs/development/python-modules/fake-useragent/default.nix
+++ b/pkgs/development/python-modules/fake-useragent/default.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  importlib-resources,
   setuptools,
   pythonOlder,
   pytestCheckHook,
@@ -26,8 +25,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = lib.optionals (pythonOlder "3.10") [ importlib-resources ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "fake_useragent" ];
