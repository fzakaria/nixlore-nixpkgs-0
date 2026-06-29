From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pwlf: 2.5.2 -> 2.5.3
Date: Mon, 29 Jun 2026 07:37:50 +0000
Message-ID: <536564.patch.dc11e8667622@nixpkgs.nixlore.dev>
In-Reply-To: <536564@nixpkgs.nixlore.dev>
References: <536564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536564/commits/dc11e8667622c68d7119da226d437f51df8e8ba6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cjekel/piecewise_linear_fit_py/compare/v2.5.2...v2.5.3

Changelog: https://github.com/cjekel/piecewise_linear_fit_py/blob/v2.5.3/CHANGELOG.md
---
 pkgs/development/python-modules/pwlf/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwlf/default.nix b/pkgs/development/python-modules/pwlf/default.nix
index 36c4e5c86336..133679bc945f 100644
--- a/pkgs/development/python-modules/pwlf/default.nix
+++ b/pkgs/development/python-modules/pwlf/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pwlf";
-  version = "2.5.2";
+  version = "2.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cjekel";
     repo = "piecewise_linear_fit_py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gN4AOmtezJ1310TVcKLsJ6rOtv0rGkQ6LjVluIeYEGQ=";
+    hash = "sha256-En8zgImub4hMVphl7c0OkdQJ1LRTEBw0kI8dSs4V+N8=";
   };
 
   build-system = [
@@ -47,5 +47,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/cjekel/piecewise_linear_fit_py/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ doronbehar ];
+    # See https://github.com/cjekel/piecewise_linear_fit_py/issues/134
+    broken = lib.versionAtLeast scipy.version "1.18";
   };
 })
