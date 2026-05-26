From: "MBanucu" <michael.banucu@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.exfat-raw: 0.1.0 -> 0.1.1
Date: Tue, 26 May 2026 19:14:16 +0000
Message-ID: <524550.patch.4158ba5509bf@nixpkgs.nixlore.dev>
In-Reply-To: <524550@nixpkgs.nixlore.dev>
References: <524550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550/commits/4158ba5509bfc9bd97de45eed77dad5dd1a1f8ca
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to v0.1.1 which replaces sudo-guarded integration tests with
pure-Python image-based tests that run in the Nix build sandbox.
---
 .../python-modules/exfat-raw/default.nix          | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/exfat-raw/default.nix b/pkgs/development/python-modules/exfat-raw/default.nix
index 2bb7b416d2f2..b06f84614610 100644
--- a/pkgs/development/python-modules/exfat-raw/default.nix
+++ b/pkgs/development/python-modules/exfat-raw/default.nix
@@ -3,19 +3,18 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  udisks2,
 }:
 
 buildPythonPackage rec {
   pname = "exfat-raw";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MBanucu";
     repo = "exfat-raw";
     rev = "v${version}";
-    hash = "sha256-nmWMmU6GNnb2vi9ebC0brpCfyFdBICdAraOqhspesng=";
+    hash = "sha256-/blT0neRmfgApHk2mVknOrC2feolhU9u8pz232TIfdg=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -23,15 +22,11 @@ buildPythonPackage rec {
   doCheck = true;
   pythonImportsCheck = [ "exfat_raw" ];
 
-  # Integration tests require sudo (losetup + mount).
-  # In the Nix build sandbox sudo is not available, so tests are skipped.
+  # Integration tests require sudo (losetup + mount) and are skipped
+  # in the Nix sandbox. Only sandbox-safe image-based tests are run.
   checkPhase = ''
     runHook preCheck
-    if command -v sudo >/dev/null 2>&1; then
-      python -m unittest discover -s tests -v
-    else
-      echo "sudo not available (sandbox) — skipping integration tests"
-    fi
+    python -m unittest discover -s tests -p 'test_exfat_raw_image.py' -v
     runHook postCheck
   '';
 
