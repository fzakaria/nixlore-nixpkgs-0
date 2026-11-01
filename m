From: "Jacek Galowicz" <jacek@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] test-driver: add doctesting in checkphase
Date: Sun, 01 Nov 2026 17:12:38 +0000
Message-ID: <581841.patch.7d47ee089504@nixpkgs.nixlore.dev>
In-Reply-To: <581841@nixpkgs.nixlore.dev>
References: <581841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581841/commits/7d47ee0895042078253f708bb56fb568263a8d8f
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 2c06392d065a..fdb946e28dc5 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -10,6 +10,7 @@
   junit-xml,
   ptpython,
   pydantic,
+  pytest,
   python,
   ovmfvartool,
   remote-pdb,
@@ -80,11 +81,14 @@ buildPythonApplication {
   doCheck = true;
 
   nativeCheckInputs = [
+    pytest
     ruff
     ty
   ];
 
   checkPhase = ''
+    echo -e "\x1b[32m## run doctests\x1b[0m"
+    pytest --doctest-modules -p no:cacheprovider test_driver
     echo -e "\x1b[32m## run ty\x1b[0m"
     # Installation adds the driver to PYTHONPATH; keep ty imports in the source tree.
     PYTHONPATH=".:$PYTHONPATH" ty check --error-on-warning test_driver extract-docstrings.py
