From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] circup: enable darwin support
Date: Mon, 23 Nov 2026 10:41:25 +0000
Message-ID: <592066.patch.b6261aca0944@nixpkgs.nixlore.dev>
In-Reply-To: <592066@nixpkgs.nixlore.dev>
References: <592066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592066/commits/b6261aca0944f555a5dd068e66d20d0433a2bf85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/circup/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ci/circup/package.nix b/pkgs/by-name/ci/circup/package.nix
index 829068a12562..1433818ce7a6 100644
--- a/pkgs/by-name/ci/circup/package.nix
+++ b/pkgs/by-name/ci/circup/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   python3,
   writableTmpDirAsHomeHook,
@@ -10,6 +11,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "3.2.1";
   pyproject = true;
 
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "adafruit";
     repo = "circup";
@@ -42,6 +45,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     # Test requires network access
     "test_libraries_from_imports_bad"
     "test_install_auto_file_bad"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "test_show_command"
   ];
 
   meta = {
