From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.triton-cuda.tests.axpy-cuda.gpuCheck: fix by making $HOME writable
Date: Wed, 11 Feb 2026 23:59:22 +0000
Message-ID: <489582.patch.d79eae6062ed@nixpkgs.nixlore.dev>
In-Reply-To: <489582@nixpkgs.nixlore.dev>
References: <489582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489582/commits/d79eae6062edb19fbe5ced9db9bd832a727af0ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0a379705cef72e298e4fbe844abae612b58bd386)
---
 pkgs/development/python-modules/triton/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 1906e1c6f75b..9b904f5b1728 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -258,6 +258,11 @@ buildPythonPackage rec {
               ps.triton
               ps.torch-no-triton
             ];
+
+            gpuCheckArgs.nativeBuildInputs = [
+              # PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
+              writableTmpDirAsHomeHook
+            ];
           }
           ''
             # Adopted from Philippe Tillet https://triton-lang.org/main/getting-started/tutorials/01-vector-add.html
