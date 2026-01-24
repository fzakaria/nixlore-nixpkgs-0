From: "medv" <mikhail@infused.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] phase-cli: 1.20.0 -> 1.21.2
Date: Sat, 24 Jan 2026 03:50:04 +0000
Message-ID: <483261.patch.baaddf2e7e87@nixpkgs.nixlore.dev>
In-Reply-To: <483261@nixpkgs.nixlore.dev>
References: <483261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483261/commits/baaddf2e7e8752e8374a8753b74259493574cdcf
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix derivation, upstream runtime dependencies changed in https://github.com/phasehq/cli/releases/tag/v1.21.0.
Add package maintainer.
---
 pkgs/by-name/ph/phase-cli/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phase-cli/package.nix b/pkgs/by-name/ph/phase-cli/package.nix
index 2ee1db1e2a3b..e0e6f10a53f0 100644
--- a/pkgs/by-name/ph/phase-cli/package.nix
+++ b/pkgs/by-name/ph/phase-cli/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "phase-cli";
-  version = "1.20.0";
+  version = "1.21.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "phasehq";
     repo = "cli";
     tag = "v${version}";
-    hash = "sha256-vhjDXQutRdkeeId2shPWFtoZGH6FXvQcWhH8MLe9JqI=";
+    hash = "sha256-nj6vSq+2pquZ5A77EG9s2IXUsmAz41xD1OkaVHrKLIA=";
   };
 
   build-system = with python3Packages; [
@@ -31,6 +31,7 @@ python3Packages.buildPythonApplication rec {
     pyyaml
     toml
     python-hcl2
+    botocore
   ];
 
   nativeCheckInputs = [
@@ -51,7 +52,10 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/phasehq/cli";
     changelog = "https://github.com/phasehq/cli/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ genga898 ];
+    maintainers = with lib.maintainers; [
+      genga898
+      medv
+    ];
     mainProgram = "phase";
   };
 }
