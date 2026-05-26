From: "MBanucu" <michael.banucu@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.exfat-raw: skip sandbox-only tests in checkPhase
Date: Tue, 26 May 2026 19:14:15 +0000
Message-ID: <524550.patch.664e8b54e04e@nixpkgs.nixlore.dev>
In-Reply-To: <524550@nixpkgs.nixlore.dev>
References: <524550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550/commits/664e8b54e04e4bd3d5c1351f8d435fc9dbd77817
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exfat-raw/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/exfat-raw/default.nix b/pkgs/development/python-modules/exfat-raw/default.nix
index 31866c3e0283..2bb7b416d2f2 100644
--- a/pkgs/development/python-modules/exfat-raw/default.nix
+++ b/pkgs/development/python-modules/exfat-raw/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  udisks2,
 }:
 
 buildPythonPackage rec {
@@ -20,12 +21,16 @@ buildPythonPackage rec {
   nativeBuildInputs = [ setuptools ];
 
   doCheck = true;
+  pythonImportsCheck = [ "exfat_raw" ];
+
+  # Integration tests require sudo (losetup + mount).
+  # In the Nix build sandbox sudo is not available, so tests are skipped.
   checkPhase = ''
     runHook preCheck
     if command -v sudo >/dev/null 2>&1; then
       python -m unittest discover -s tests -v
     else
-      echo "sudo not available (build sandbox) — skipping tests"
+      echo "sudo not available (sandbox) — skipping integration tests"
     fi
     runHook postCheck
   '';
