From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rmrl: add updateScript
Date: Sat, 20 Sep 2025 20:02:35 +0000
Message-ID: <444758.patch.9481487329de@nixpkgs.nixlore.dev>
In-Reply-To: <444758@nixpkgs.nixlore.dev>
References: <444758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444758/commits/9481487329de8db67b81f352df81ec2ff9c277db
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rmrl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/rmrl/default.nix b/pkgs/development/python-modules/rmrl/default.nix
index 25ab4201ffbf..734e826359bf 100644
--- a/pkgs/development/python-modules/rmrl/default.nix
+++ b/pkgs/development/python-modules/rmrl/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  unstableGitUpdater,
   poetry-core,
   pdfrw,
   reportlab,
@@ -51,6 +52,8 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "rmrl" ];
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Render reMarkable documents to PDF";
     homepage = "https://github.com/benneti/rmrl";
