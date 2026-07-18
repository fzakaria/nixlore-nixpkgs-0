From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pwlf: 2.5.3 -> 2.6.0
Date: Sat, 18 Jul 2026 18:14:04 +0000
Message-ID: <543290.patch.24ecc4b4c8dd@nixpkgs.nixlore.dev>
In-Reply-To: <543290@nixpkgs.nixlore.dev>
References: <543290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543290/commits/24ecc4b4c8dda7d52fd56c8810f553e6960e2c00
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cjekel/piecewise_linear_fit_py/compare/v2.5.3...v2.6.0

Changelog: https://github.com/cjekel/piecewise_linear_fit_py/blob/v2.6.0/CHANGELOG.md
---
 pkgs/development/python-modules/pwlf/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pwlf/default.nix b/pkgs/development/python-modules/pwlf/default.nix
index 133679bc945f..4e7d727dbadc 100644
--- a/pkgs/development/python-modules/pwlf/default.nix
+++ b/pkgs/development/python-modules/pwlf/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pwlf";
-  version = "2.5.3";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cjekel";
     repo = "piecewise_linear_fit_py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-En8zgImub4hMVphl7c0OkdQJ1LRTEBw0kI8dSs4V+N8=";
+    hash = "sha256-RBGOQTvnLm0XdIfDItce38Cdt8+tYr7SL0QzTbkS/fQ=";
   };
 
   build-system = [
@@ -47,7 +47,5 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/cjekel/piecewise_linear_fit_py/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ doronbehar ];
-    # See https://github.com/cjekel/piecewise_linear_fit_py/issues/134
-    broken = lib.versionAtLeast scipy.version "1.18";
   };
 })
