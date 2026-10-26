From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.arelle: use sitePackages for python install path
Date: Mon, 26 Oct 2026 15:23:24 +0000
Message-ID: <579272.patch.18f00c017a99@nixpkgs.nixlore.dev>
In-Reply-To: <579272@nixpkgs.nixlore.dev>
References: <579272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579272/commits/18f00c017a9941e688ff405e8f04317d1aef9afc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arelle/test-cli.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/arelle/test-cli.nix b/pkgs/development/python-modules/arelle/test-cli.nix
index 90b1572015a7..2b8c0187ecc5 100644
--- a/pkgs/development/python-modules/arelle/test-cli.nix
+++ b/pkgs/development/python-modules/arelle/test-cli.nix
@@ -7,6 +7,7 @@
   lib,
   runCommand,
   arelle,
+  python,
 }:
 
 runCommand "arelle-test-cli${lib.optionalString (!arelle.hasGUI) "-headless"}"
@@ -78,7 +79,7 @@ runCommand "arelle-test-cli${lib.optionalString (!arelle.hasGUI) "-headless"}"
 
     # Test with the built-in empty instance from arelle config
     arelleCmdLine \
-      --file "${arelle}/lib/python3.13/site-packages/arelle/config/empty-instance.xml" \
+      --file "${arelle}/${python.sitePackages}/arelle/config/empty-instance.xml" \
       --validate \
       --disablePersistentConfig \
       --internetConnectivity=offline \
