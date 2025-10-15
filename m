From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.setproctitle: fix darwin build
Date: Wed, 15 Oct 2025 05:50:42 +0000
Message-ID: <452169.patch.9d8f8d668c09@nixpkgs.nixlore.dev>
In-Reply-To: <452169@nixpkgs.nixlore.dev>
References: <452169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452169/commits/9d8f8d668c094527948b209741d99cffccc1ef6d
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests got re-enabled in https://github.com/NixOS/nixpkgs/pull/444696, but one of them fails on Darwin: https://github.com/dvarrazzo/py-setproctitle/blob/master/tests/setproctitle_test.py#L73C5-L73C29

I couldn't figure out the root cause, maybe it has to do with the Nix builder environment or the nixbld user running the tests? I verified that the library works when invoked from a Nix shell by a regular user.
---
 pkgs/development/python-modules/setproctitle/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
index fdb412cb499e..aa1211029abb 100644
--- a/pkgs/development/python-modules/setproctitle/default.nix
+++ b/pkgs/development/python-modules/setproctitle/default.nix
@@ -5,6 +5,7 @@
   setuptools,
   pytestCheckHook,
   procps,
+  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -26,6 +27,9 @@ buildPythonPackage rec {
     procps
   ];
 
+  # Setting the process title fails on macOS in the Nix builder environment (regardless of sandboxing)
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [ "test_setproctitle_darwin" ];
+
   pythonImportsCheck = [ "setproctitle" ];
 
   meta = {
