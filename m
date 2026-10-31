From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] esphome: disable failing test on macos
Date: Sat, 31 Oct 2026 02:50:01 +0000
Message-ID: <581242.patch.8d0f1c1b278a@nixpkgs.nixlore.dev>
In-Reply-To: <581242@nixpkgs.nixlore.dev>
References: <581242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581242/commits/8d0f1c1b278ac862f9192cd1ec21777addec56ce
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: hesiod <git@miglix.eu>
---
 pkgs/by-name/es/esphome/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 0f89b7533778..5e8a32c04e2c 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -197,6 +197,10 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "tests/unit_tests/test_main.py::test_upload_using_esptool_arduino_toolchain"
     # we are not always on apple silicon
     "tests/unit_tests/test_platformio_pch_script.py::test_pch_script_gcc10_wrapper_on_apple_silicon"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # OSError: No username set in the environment
+    "tests/unit_tests/test_main.py::test_check_permissions_unreadable_port"
   ];
 
   passthru = {
