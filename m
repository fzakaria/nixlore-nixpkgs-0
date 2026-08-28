From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.e2b: 2.39.1 -> 2.46.1
Date: Fri, 28 Aug 2026 19:52:15 +0000
Message-ID: <557489.patch.2dc45f64b994@nixpkgs.nixlore.dev>
In-Reply-To: <557489@nixpkgs.nixlore.dev>
References: <557489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557489/commits/2dc45f64b994b43eae802dfc7ed3396e7fd456e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/e2b-dev/E2B/releases/tag/@e2b/python-sdk@2.46.1
---
 pkgs/development/python-modules/e2b/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/e2b/default.nix b/pkgs/development/python-modules/e2b/default.nix
index 32cb4d46e01d..1fceb6c18e6b 100644
--- a/pkgs/development/python-modules/e2b/default.nix
+++ b/pkgs/development/python-modules/e2b/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "e2b";
-  version = "2.39.1";
+  version = "2.46.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
     owner = "e2b-dev";
     repo = "E2B";
     tag = "@e2b/python-sdk@${finalAttrs.version}";
-    hash = "sha256-bB5MGXd3W66/hjodSqTAmlnr6iJjGx/5ET6nOofdkrI=";
+    hash = "sha256-DtrTcDTpqHHRzDsboTdIDqyGUY2lCluw4EUMFt7lfo0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python-sdk";
@@ -47,6 +47,8 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "uv_build>=0.10.0,<0.11.0" "uv_build"
   '';
 
+  pythonRelaxDeps = [ "h2" ];
+
   build-system = [
     uv-build
   ];
