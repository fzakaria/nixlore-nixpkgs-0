From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.safetensors: add fsspec
Date: Tue, 09 Sep 2025 06:10:17 +0000
Message-ID: <441390.patch.443fdc03f8fa@nixpkgs.nixlore.dev>
In-Reply-To: <441390@nixpkgs.nixlore.dev>
References: <441390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441390/commits/443fdc03f8fa42b39d6752831803840745f0491a
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/safetensors/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/safetensors/default.nix b/pkgs/development/python-modules/safetensors/default.nix
index b0a20ac9e064..7a695ce0d610 100644
--- a/pkgs/development/python-modules/safetensors/default.nix
+++ b/pkgs/development/python-modules/safetensors/default.nix
@@ -19,6 +19,7 @@
   pytest,
   pytest-benchmark,
   hypothesis,
+  fsspec,
 
   # tests
   pytestCheckHook,
@@ -81,6 +82,7 @@ buildPythonPackage rec {
       pytest
       pytest-benchmark
       hypothesis
+      fsspec
     ];
     all = self.torch ++ self.numpy ++ self.pinned-tf ++ self.jax ++ self.paddlepaddle ++ self.testing;
     dev = self.all;
@@ -91,6 +93,7 @@ buildPythonPackage rec {
     numpy
     pytestCheckHook
     torch
+    fsspec
   ];
 
   enabledTestPaths = [ "tests" ];
