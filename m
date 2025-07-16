From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-unmagic: add update script
Date: Wed, 16 Jul 2025 17:13:02 +0000
Message-ID: <425845.patch.2c9de9e1f1ab@nixpkgs.nixlore.dev>
In-Reply-To: <425845@nixpkgs.nixlore.dev>
References: <425845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425845/commits/2c9de9e1f1ab959bb057b39ff62cc58ac3b1dc81
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-unmagic/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pytest-unmagic/default.nix b/pkgs/development/python-modules/pytest-unmagic/default.nix
index 946478de5f68..e770516cb457 100644
--- a/pkgs/development/python-modules/pytest-unmagic/default.nix
+++ b/pkgs/development/python-modules/pytest-unmagic/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  gitUpdater,
   flit-core,
   pytest,
 }:
@@ -29,6 +30,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "unmagic" ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
   meta = {
     description = "Pytest fixtures with conventional import semantics";
     homepage = "https://github.com/dimagi/pytest-unmagic";
