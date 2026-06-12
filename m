From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hid-tools: modernize
Date: Fri, 12 Jun 2026 18:21:00 +0000
Message-ID: <531100.patch.76c56e207239@nixpkgs.nixlore.dev>
In-Reply-To: <531100@nixpkgs.nixlore.dev>
References: <531100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531100/commits/76c56e207239938c570a57bcaa75efe817d32ff0
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hid-tools/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hi/hid-tools/package.nix b/pkgs/by-name/hi/hid-tools/package.nix
index 663dd228d381..b85d590e2b01 100644
--- a/pkgs/by-name/hi/hid-tools/package.nix
+++ b/pkgs/by-name/hi/hid-tools/package.nix
@@ -1,10 +1,10 @@
 {
-  python3,
+  python3Packages,
   lib,
   fetchFromGitLab,
 }:
 
-python3.pkgs.buildPythonPackage rec {
+python3Packages.buildPythonPackage (finalAttrs: {
   pname = "hid-tools";
   version = "0.12";
 
@@ -14,16 +14,16 @@ python3.pkgs.buildPythonPackage rec {
     domain = "gitlab.freedesktop.org";
     owner = "libevdev";
     repo = "hid-tools";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-00Vsnjio8LEcuCfvNVEbFpJ2JabmMZqwXli1My5SVWs=";
   };
 
-  nativeBuildInputs = with python3.pkgs; [
+  build-system = with python3Packages; [
     hatchling
     pypandoc
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3Packages; [
     libevdev
     parse
     pyyaml
@@ -33,7 +33,7 @@ python3.pkgs.buildPythonPackage rec {
     typing-extensions
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python3Packages; [
     pytestCheckHook
   ];
 
@@ -52,4 +52,4 @@ python3.pkgs.buildPythonPackage rec {
     license = lib.licenses.mit;
     teams = [ lib.teams.freedesktop ];
   };
-}
+})
