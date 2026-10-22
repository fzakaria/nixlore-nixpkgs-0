From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.robot-descriptions: migrate to finalAttrs
Date: Thu, 22 Oct 2026 03:48:14 +0000
Message-ID: <577176.patch.27222f53f575@nixpkgs.nixlore.dev>
In-Reply-To: <577176@nixpkgs.nixlore.dev>
References: <577176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577176/commits/27222f53f575bd6a3dad11ae91f5ba4fd480285e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/robot-descriptions/default.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/robot-descriptions/default.nix b/pkgs/development/python-modules/robot-descriptions/default.nix
index f86c6d55e38f..52e39c10a865 100644
--- a/pkgs/development/python-modules/robot-descriptions/default.nix
+++ b/pkgs/development/python-modules/robot-descriptions/default.nix
@@ -14,7 +14,7 @@
   yourdfpy,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "robot-descriptions";
   version = "3.3.0";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "robot-descriptions";
     repo = "robot_descriptions.py";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-CEEIiSzBDb+MGPi8qHbPtbhBIjkGmsqhVIjsTzsRdTk=";
   };
 
@@ -57,8 +57,8 @@ buildPythonPackage rec {
   meta = {
     description = "Access 125+ robot descriptions from the main Python robotics frameworks";
     homepage = "https://github.com/robot-descriptions/robot_descriptions.py";
-    changelog = "https://github.com/robot-descriptions/robot_descriptions.py/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/robot-descriptions/robot_descriptions.py/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nim65s ];
   };
-}
+})
