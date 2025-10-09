From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.ec2-metadata: remove update-script
Date: Thu, 09 Oct 2025 18:48:19 +0000
Message-ID: <450391.patch.95529992430c@nixpkgs.nixlore.dev>
In-Reply-To: <450391@nixpkgs.nixlore.dev>
References: <450391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450391/commits/95529992430cd1ed2a12068429ae5e14f78c2c57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the nix-update-script from passthru.
---
 pkgs/development/python-modules/ec2-metadata/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/ec2-metadata/default.nix b/pkgs/development/python-modules/ec2-metadata/default.nix
index b162683da21e..d4d050a6b87c 100644
--- a/pkgs/development/python-modules/ec2-metadata/default.nix
+++ b/pkgs/development/python-modules/ec2-metadata/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   setuptools,
   requests,
-  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -30,8 +29,6 @@ buildPythonPackage rec {
     "ec2_metadata"
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Easy interface to query the EC2 metadata API, with caching";
     homepage = "https://pypi.org/project/ec2-metadata/";
