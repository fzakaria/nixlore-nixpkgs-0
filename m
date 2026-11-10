From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] python3Packages.ward: fix updateScript
Date: Tue, 10 Nov 2026 05:35:19 +0000
Message-ID: <585926.patch.3700a0bb72c9@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/3700a0bb72c9ff59ef1ef4867751593e707ff3e4
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/python-modules/ward/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ward/default.nix b/pkgs/development/python-modules/ward/default.nix
index 24efd536d00c..af30c06982a3 100644
--- a/pkgs/development/python-modules/ward/default.nix
+++ b/pkgs/development/python-modules/ward/default.nix
@@ -6,6 +6,7 @@
   click-default-group,
   cucumber-tag-expressions,
   fetchFromGitHub,
+  gitUpdater,
   pluggy,
   poetry-core,
   pprintpp,
@@ -43,6 +44,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ward" ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "release/"; };
+
   meta = {
     description = "Test framework for Python";
     homepage = "https://github.com/darrenburns/ward";
