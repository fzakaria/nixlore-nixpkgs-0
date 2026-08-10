From: "darkyzhou" <me@zqy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.selenium: disable test_errors_if_not_file on loongarch64-linux
Date: Mon, 10 Aug 2026 21:39:41 +0000
Message-ID: <551285.patch.3c949f1bb159@nixpkgs.nixlore.dev>
In-Reply-To: <551285@nixpkgs.nixlore.dev>
References: <551285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551285/commits/3c949f1bb15954c5cd8773c03d6f372ef429ecae
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Selenium Manager does not ship a binary for linux/loongarch64, causing
test_errors_if_not_file to fail with "Unsupported platform/architecture
combination: linux/loongarch64" instead of the expected "Unable to obtain
working Selenium Manager binary". This is the same issue already worked
around for aarch64-linux.
---
 pkgs/development/python-modules/selenium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
index a72569d8f5a0..a7398f1f0ea2 100644
--- a/pkgs/development/python-modules/selenium/default.nix
+++ b/pkgs/development/python-modules/selenium/default.nix
@@ -93,8 +93,8 @@ buildPythonPackage rec {
     # Fails to find browsers during test phase
     "test/selenium"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-    # Unsupported platform/architecture combination: linux/aarch64
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && (!stdenv.hostPlatform.isx86_64)) [
+    # Unsupported platform/architecture combination: linux/{aarch64,loongarch64}
     "test/unit/selenium/webdriver/common/selenium_manager_tests.py::test_errors_if_not_file"
   ];
 
