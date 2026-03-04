From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calendar-cli: run versionCheckHook
Date: Wed, 04 Mar 2026 00:45:51 +0000
Message-ID: <496409.patch.c0fd49824cf0@nixpkgs.nixlore.dev>
In-Reply-To: <496409@nixpkgs.nixlore.dev>
References: <496409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496409/commits/c0fd49824cf01c14ab91ed20d0d37b2bc2757092
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calendar-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/calendar-cli/package.nix b/pkgs/by-name/ca/calendar-cli/package.nix
index 1f40239015e3..e160cfef0863 100644
--- a/pkgs/by-name/ca/calendar-cli/package.nix
+++ b/pkgs/by-name/ca/calendar-cli/package.nix
@@ -5,6 +5,7 @@
   nixosTests,
   perl,
   radicale,
+  versionCheckHook,
   which,
   xandikos,
 }:
@@ -51,18 +52,21 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = [
     perl
     (python3.pkgs.toPythonModule (radicale.override { inherit python3; }))
+    versionCheckHook
     which
     xandikos
   ];
 
   checkPhase = ''
     runHook preCheck
+    runHook preInstallCheck
 
     pushd tests
     ./test_calendar-cli.sh
     popd
 
     runHook postCheck
+    runHook postInstallCheck
   '';
 
   passthru.tests = {
