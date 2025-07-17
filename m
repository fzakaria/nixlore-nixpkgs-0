From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optuna-dashboard: temporarily disable tests on Darwin
Date: Thu, 17 Jul 2025 19:53:14 +0000
Message-ID: <426193.patch.9b037d6d7954@nixpkgs.nixlore.dev>
In-Reply-To: <426193@nixpkgs.nixlore.dev>
References: <426193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426193/commits/9b037d6d79548afe1e2b146bf79211787490421f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optuna-dashboard/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/optuna-dashboard/default.nix b/pkgs/development/python-modules/optuna-dashboard/default.nix
index 0d15f7496d3f..24938f659345 100644
--- a/pkgs/development/python-modules/optuna-dashboard/default.nix
+++ b/pkgs/development/python-modules/optuna-dashboard/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   alembic,
@@ -67,6 +68,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "optuna_dashboard" ];
 
+  # Temporarily disable tests as they hang due to a torch bug on darwin
+  # Will revert in https://github.com/NixOS/nixpkgs/pull/424873
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   meta = {
     description = "Real-time Web Dashboard for Optuna";
     homepage = "https://github.com/optuna/optuna-dashboard";
