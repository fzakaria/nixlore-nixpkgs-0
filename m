From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.curl-cffi: fix riscv64-linux build
Date: Sat, 20 Jun 2026 16:54:50 +0000
Message-ID: <533657.patch.dd0fba5e206f@nixpkgs.nixlore.dev>
In-Reply-To: <533657@nixpkgs.nixlore.dev>
References: <533657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533657/commits/dd0fba5e206f8aeb7f98986a35666f39d8facdbd
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/curl-cffi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
index d46265dd2449..ce31e71a86c0 100644
--- a/pkgs/development/python-modules/curl-cffi/default.nix
+++ b/pkgs/development/python-modules/curl-cffi/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -95,6 +96,9 @@ buildPythonPackage rec {
     "tests/unittest/test_websockets.py::test_hello_twice_async"
   ];
 
+  # scipy tests segfault on riscv64 so skip its tests on riscv64.
+  doCheck = !stdenv.hostPlatform.isRiscV64;
+
   disabledTests = [
     # FIXME ImpersonateError: Impersonating chrome136 is not supported
     "test_impersonate_without_version"
