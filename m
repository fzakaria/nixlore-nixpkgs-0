From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyrad: set updateScript
Date: Sun, 21 Sep 2025 00:55:15 +0000
Message-ID: <444819.patch.4ba4fae2b18a@nixpkgs.nixlore.dev>
In-Reply-To: <444819@nixpkgs.nixlore.dev>
References: <444819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444819/commits/4ba4fae2b18a7dba40a01f7f238076470be71ca2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stops the robot from making downgrade PRs.
---
 pkgs/development/python-modules/pyrad/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyrad/default.nix b/pkgs/development/python-modules/pyrad/default.nix
index ec16ae14fcd2..33ac5586b71a 100644
--- a/pkgs/development/python-modules/pyrad/default.nix
+++ b/pkgs/development/python-modules/pyrad/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  nix-update-script,
   unittestCheckHook,
   poetry-core,
 }:
@@ -29,6 +30,10 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "pyrad" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Python RADIUS Implementation";
     homepage = "https://github.com/pyradius/pyrad";
