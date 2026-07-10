From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.samplerate-ledfx: ignore timing sensitive test
Date: Fri, 10 Jul 2026 17:33:19 +0000
Message-ID: <540451.patch.1fe4483927ab@nixpkgs.nixlore.dev>
In-Reply-To: <540451@nixpkgs.nixlore.dev>
References: <540451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540451/commits/1fe4483927abf3b2b4adec7b32b5e99b59ce2a24
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/samplerate-ledfx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/samplerate-ledfx/default.nix b/pkgs/development/python-modules/samplerate-ledfx/default.nix
index cb6fc5443fcb..13f342d05c5f 100644
--- a/pkgs/development/python-modules/samplerate-ledfx/default.nix
+++ b/pkgs/development/python-modules/samplerate-ledfx/default.nix
@@ -56,6 +56,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # timing sensitive: AssertionError: Expected speedup > 1.0, got 0.68x
+    "tests/test_threading_performance.py::test_conditional_gil_release_large_data_threading"
+  ];
+
   pythonImportsCheck = [ "samplerate" ];
 
   meta = {
