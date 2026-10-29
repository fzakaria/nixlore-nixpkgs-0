From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] pywal16: modernize
Date: Thu, 29 Oct 2026 01:01:56 +0000
Message-ID: <580329.patch.8e38269d9eb1@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/8e38269d9eb1bd618ec03e06652a8b481afdda20
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4569635fcfe32962ce85a13943cf94e6c30d8f9a)
---
 pkgs/by-name/py/pywal16/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
index db135c7e95ad..c30a535bd819 100644
--- a/pkgs/by-name/py/pywal16/package.nix
+++ b/pkgs/by-name/py/pywal16/package.nix
@@ -15,7 +15,7 @@
   withModernColorthief ? false,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "pywal16";
   version = "3.8.15";
   pyproject = true;
@@ -23,7 +23,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "eylles";
     repo = "pywal16";
-    tag = version;
+    tag = "${finalAttrs.version}";
     hash = "sha256-2KlVeOrF/nfRZk12gthDJ08xNvVbP5em3eXPMudo1Vs=";
   };
 
@@ -32,11 +32,11 @@ python3.pkgs.buildPythonApplication rec {
   nativeBuildInputs = [ installShellFiles ];
 
   dependencies =
-    lib.optionals withColorthief optional-dependencies.colorthief
-    ++ lib.optionals withColorz optional-dependencies.colorz
-    ++ lib.optionals withFastColorthief optional-dependencies.fast-colorthief
-    ++ lib.optionals withHaishoku optional-dependencies.haishoku
-    ++ lib.optionals withModernColorthief optional-dependencies.modern_colorthief;
+    lib.optionals withColorthief finalAttrs.passthru.optional-dependencies.colorthief
+    ++ lib.optionals withColorz finalAttrs.passthru.optional-dependencies.colorz
+    ++ lib.optionals withFastColorthief finalAttrs.passthru.optional-dependencies.fast-colorthief
+    ++ lib.optionals withHaishoku finalAttrs.passthru.optional-dependencies.haishoku
+    ++ lib.optionals withModernColorthief finalAttrs.passthru.optional-dependencies.modern_colorthief;
 
   nativeCheckInputs = [
     python3.pkgs.pytestCheckHook
@@ -80,9 +80,9 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "16 colors fork of pywal";
     homepage = "https://github.com/eylles/pywal16";
-    changelog = "https://github.com/eylles/pywal16/blob/refs/tags/${version}/CHANGELOG.md";
+    changelog = "https://github.com/eylles/pywal16/blob/refs/tags/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "wal";
   };
-}
+})
