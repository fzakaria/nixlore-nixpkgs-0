From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocrmypdf: fix tests on machines with more than 256 cores
Date: Wed, 03 Sep 2025 21:37:32 +0000
Message-ID: <439987.patch.85e71f041774@nixpkgs.nixlore.dev>
In-Reply-To: <439987@nixpkgs.nixlore.dev>
References: <439987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439987/commits/85e71f0417744fa22ce11c014877b3f81d35953c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ocrmypdf/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
index 30b05a04eead..150a85a3a1b4 100644
--- a/pkgs/development/python-modules/ocrmypdf/default.nix
+++ b/pkgs/development/python-modules/ocrmypdf/default.nix
@@ -83,6 +83,16 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ocrmypdf" ];
 
+  # Dynamically limit parallel test execution to max 256 cores
+  # Override the default "-n auto" from pyproject.toml which uses all CPU cores.
+  # This because the ocrmypdf cli limits 256 jobs internally and will break otherwise
+  preCheck = ''
+    # Use NIX_BUILD_CORES, capped at 256
+    cores=$(( NIX_BUILD_CORES > 256 ? 256 : NIX_BUILD_CORES ))
+    # Override the "-n auto" from pyproject.toml with our calculated value
+    pytestFlagsArray+=("-n" "$cores")
+  '';
+
   disabledTests = [
     # Broken by Python 3.13.4 change
     # https://github.com/python/cpython/commit/8e923f36596370aedfdfb12251447bface41317a
