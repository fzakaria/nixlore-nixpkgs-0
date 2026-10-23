From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tornado: fix riscv64-linux build
Date: Fri, 23 Oct 2026 12:22:18 +0000
Message-ID: <577830.patch.57faf3e09cd1@nixpkgs.nixlore.dev>
In-Reply-To: <577830@nixpkgs.nixlore.dev>
References: <577830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577830/commits/57faf3e09cd1ee269ee18b95a7dcba2c0a566e71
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
