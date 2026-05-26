From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nvidia-cutlass-dsl: enable pythonImportsCheck
Date: Tue, 26 May 2026 19:03:11 +0000
Message-ID: <524544.patch.4eda56ae1469@nixpkgs.nixlore.dev>
In-Reply-To: <524544@nixpkgs.nixlore.dev>
References: <524544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524544/commits/4eda56ae14696a5bf9b4f9e895522d5d927b1795
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/nvidia-cutlass-dsl/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
index 59f4cd405157..a57b71de3e32 100644
--- a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
+++ b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
@@ -27,9 +27,7 @@ buildPythonPackage (finalAttrs: {
     nvidia-cutlass-dsl-libs-base
   ];
 
-  # The `cutlass` module is provided by `nvidia-cutlass-dsl-libs-base` via a `.pth` file.
-  # pythonImportsCheck uses PYTHONPATH, which Python's site.py doesn't scan for `.pth` files.
-  dontUsePythonImportsCheck = true;
+  pythonImportsCheck = [ "cutlass" ];
 
   # No tests in the Pypi archive
   doCheck = false;
