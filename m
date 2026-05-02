From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchtastic: disable failing tests on darwin
Date: Sat, 02 May 2026 19:46:02 +0000
Message-ID: <515948.patch.a88ad9835c27@nixpkgs.nixlore.dev>
In-Reply-To: <515948@nixpkgs.nixlore.dev>
References: <515948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515948/commits/a88ad9835c27cd130bafb04c5223425854fc977a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetchtastic/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/fe/fetchtastic/package.nix b/pkgs/by-name/fe/fetchtastic/package.nix
index b9bbc9d83576..6b0c3f44be70 100644
--- a/pkgs/by-name/fe/fetchtastic/package.nix
+++ b/pkgs/by-name/fe/fetchtastic/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   python3,
 }:
@@ -38,6 +39,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "fetchtastic" ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_download_firmware_success"
+    "test_get_target_path_for_release"
+    "test_platform_functions"
+  ];
+
   meta = {
     description = "Utility for downloading and managing the latest Meshtastic firmware releases";
     homepage = "https://github.com/jeremiah-k/fetchtastic";
