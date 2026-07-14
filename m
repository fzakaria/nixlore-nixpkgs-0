From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.tilt-pi: fix version metadata
Date: Tue, 14 Jul 2026 15:39:42 +0000
Message-ID: <541843.patch.5f8a3d3cfa2e@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/5f8a3d3cfa2e5abd1d2727ae2b9ed05871b652a6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tilt-pi/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/tilt-pi/default.nix b/pkgs/development/python-modules/tilt-pi/default.nix
index 03b700368773..5bac66b0a38d 100644
--- a/pkgs/development/python-modules/tilt-pi/default.nix
+++ b/pkgs/development/python-modules/tilt-pi/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   lib,
   poetry-core,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
 }:
@@ -20,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-jGy7nwSblF486ldt4ShBEmmZtb0c4+7IuI10cN7Bw1A=";
   };
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
