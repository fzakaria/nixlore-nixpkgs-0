From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blint: 2.4.1 -> 3.0.0
Date: Wed, 08 Oct 2025 21:54:58 +0000
Message-ID: <450081.patch.c671bc5a5ef5@nixpkgs.nixlore.dev>
In-Reply-To: <450081@nixpkgs.nixlore.dev>
References: <450081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450081/commits/c671bc5a5ef5762147533a875a72b16681a957fd
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blint/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index 53c94088cf0b..d3cb823dc13c 100644
--- a/pkgs/by-name/bl/blint/package.nix
+++ b/pkgs/by-name/bl/blint/package.nix
@@ -2,20 +2,20 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  versionCheckHook,
+  writableTmpDirAsHomeHook,
   nixosTests,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "blint";
-  version = "2.4.1";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "owasp-dep-scan";
     repo = "blint";
     tag = "v${version}";
-    hash = "sha256-mGeC7+YzQWSlT3sW2la/f21fN8V+YoFd4fwj/PBPCMI=";
+    hash = "sha256-9Hc6tv0oVtgaH3qOVDJvxkXteHkkqzLdA7iHLNRqCdk=";
   };
 
   build-system = [
@@ -51,6 +51,7 @@ python3Packages.buildPythonApplication rec {
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     pytest-cov-stub
+    writableTmpDirAsHomeHook
   ];
 
   # only runs on windows and fails, obviously
