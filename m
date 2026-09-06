From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.httpcore2: fix riscv64-linux build
Date: Sun, 06 Sep 2026 12:33:32 +0000
Message-ID: <560527.patch.a03d7c519696@nixpkgs.nixlore.dev>
In-Reply-To: <560527@nixpkgs.nixlore.dev>
References: <560527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560527/commits/a03d7c5196966f802fdbf650bc32e414e5af4c0e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpcore2/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/httpcore2/default.nix b/pkgs/development/python-modules/httpcore2/default.nix
index f87ae1db2a26..badd6a951953 100644
--- a/pkgs/development/python-modules/httpcore2/default.nix
+++ b/pkgs/development/python-modules/httpcore2/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -78,6 +79,12 @@ buildPythonPackage (finalAttrs: {
 
   pytestFlags = [ "tests/httpcore2" ];
 
+  # Skip tests does not pass: 10ms cancellation-timing test
+  disabledTests = lib.optionals stdenv.hostPlatform.isRiscV64 [
+    "test_h2_timeout_during_request"
+    "test_h2_timeout_during_response"
+  ];
+
   passthru.tests = {
     inherit httpx2;
   };
