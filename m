From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fava-dashboards: 1.2.0 -> 2.0.0b2
Date: Mon, 05 Jan 2026 07:08:03 +0000
Message-ID: <477058.patch.af34ff1e5d88@nixpkgs.nixlore.dev>
In-Reply-To: <477058@nixpkgs.nixlore.dev>
References: <477058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477058/commits/af34ff1e5d88c004d09ae10f605b039a73d88800
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fava-dashboards/default.nix     | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/fava-dashboards/default.nix b/pkgs/development/python-modules/fava-dashboards/default.nix
index 9b1424be243e..5114ce11ae65 100644
--- a/pkgs/development/python-modules/fava-dashboards/default.nix
+++ b/pkgs/development/python-modules/fava-dashboards/default.nix
@@ -2,23 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  stdenv,
+
   beanquery,
   fava,
   hatch-vcs,
   hatchling,
   pyyaml,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "fava-dashboards";
-  version = "1.2.0";
+  version = "2.0.0b2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andreasgerstmayr";
     repo = "fava-dashboards";
-    rev = "v${version}";
-    hash = "sha256-0524Mx93bJ4DKTb3gYps+C7dzhzuNd7YIvqeCtZz2f0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JvvGIHALMHewx4vYdjzZPAYz+FhXzX/vgbaQIcRvbus=";
   };
 
   build-system = [
@@ -37,8 +37,8 @@ buildPythonPackage rec {
   meta = {
     description = "Custom Dashboards for Beancount in Fava";
     homepage = "https://github.com/andreasgerstmayr/fava-dashboards";
-    changelog = "https://github.com/andreasgerstmayr/fava-dashboards/blob/main/CHANGELOG.md";
+    changelog = "https://github.com/andreasgerstmayr/fava-dashboards/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ambroisie ];
   };
-}
+})
