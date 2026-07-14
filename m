From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.pyrail: fix version metadata
Date: Tue, 14 Jul 2026 15:39:44 +0000
Message-ID: <541843.patch.934118b04a35@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/934118b04a35f7777a5b2c05f8fc8dbedf504ecf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrail/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyrail/default.nix b/pkgs/development/python-modules/pyrail/default.nix
index 6069db6db723..ce1f523c733d 100644
--- a/pkgs/development/python-modules/pyrail/default.nix
+++ b/pkgs/development/python-modules/pyrail/default.nix
@@ -5,6 +5,7 @@
   lib,
   mashumaro,
   poetry-core,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
 }:
@@ -21,6 +22,8 @@ buildPythonPackage rec {
     hash = "sha256-MFsFtspL9cmhwu2oo8wx0Sjx2VpQe92JP9e0M7U8CL8=";
   };
 
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
