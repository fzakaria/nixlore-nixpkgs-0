From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.tornado: fix riscv64-linux build
Date: Sun, 06 Sep 2026 18:56:47 +0000
Message-ID: <560645.patch.8103fcf05268@nixpkgs.nixlore.dev>
In-Reply-To: <560645@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645/commits/8103fcf05268c2ec9fba6e3d1ce8ed0044398b9e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tornado/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/tornado/default.nix b/pkgs/development/python-modules/tornado/default.nix
index 2cd462786b20..a66178ea994d 100644
--- a/pkgs/development/python-modules/tornado/default.nix
+++ b/pkgs/development/python-modules/tornado/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -37,6 +38,11 @@ buildPythonPackage (finalAttrs: {
   # To allow tests to pass on slower/high-load machines
   env.ASYNC_TEST_TIMEOUT = 30;
 
+  # Skip test does not pass: gen.with_timeout(0.2s) against a full gc.collect(2)
+  disabledTests = lib.optionals stdenv.hostPlatform.isRiscV64 [
+    "test_gc"
+  ];
+
   disabledTestPaths = [
     # additional tests that have extra dependencies, run slowly, or produce more output than a simple pass/fail
     # https://github.com/tornadoweb/tornado/blob/v6.2.0/maint/test/README
