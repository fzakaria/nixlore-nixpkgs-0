From: "Alessio Caiazza" <code.git@caiazza.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.plux: disable test incompatible with pytest 9
Date: Thu, 02 Apr 2026 10:57:55 +0000
Message-ID: <505983.patch.c284e4be6cf8@nixpkgs.nixlore.dev>
In-Reply-To: <505983@nixpkgs.nixlore.dev>
References: <505983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505983/commits/c284e4be6cf8f6b15d41ed3d1609b91f9ed8b315
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_resolve_distribution_information fails with pytest >= 9.0.2 because
pytest now uses PEP 639 License-Expression metadata instead of the legacy
License field. Upstream pins pytest==8.4.1 in CI and has not encountered
this yet.

Upstream fix: https://github.com/localstack/plux/pull/46
---
 pkgs/development/python-modules/plux/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/plux/default.nix b/pkgs/development/python-modules/plux/default.nix
index 3a469665f582..329e81f4d2bb 100644
--- a/pkgs/development/python-modules/plux/default.nix
+++ b/pkgs/development/python-modules/plux/default.nix
@@ -34,6 +34,13 @@ buildPythonPackage rec {
     export HOME=$TMPDIR
   '';
 
+  disabledTests = [
+    # Fails with pytest >= 9 which uses PEP 639 License-Expression metadata
+    # instead of legacy License field. Upstream pins pytest==8.4.1 in CI.
+    # https://github.com/localstack/plux/pull/46
+    "test_resolve_distribution_information"
+  ];
+
   pythonImportsCheck = [ "plugin.core" ];
 
   meta = {
