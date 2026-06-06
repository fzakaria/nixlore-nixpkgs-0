From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.whichcraft: cleanup unused glibcLocales
Date: Sat, 06 Jun 2026 17:27:09 +0000
Message-ID: <528879.patch.8bd5bfeceb38@nixpkgs.nixlore.dev>
In-Reply-To: <528879@nixpkgs.nixlore.dev>
References: <528879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528879/commits/8bd5bfeceb3880ba7b850ce6f9cb2e8855bcd806
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing this causes now changes apart from the store path changing
---
 pkgs/development/python-modules/whichcraft/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/whichcraft/default.nix b/pkgs/development/python-modules/whichcraft/default.nix
index a8e78bc8ab45..407c431512af 100644
--- a/pkgs/development/python-modules/whichcraft/default.nix
+++ b/pkgs/development/python-modules/whichcraft/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchPypi,
   pytest,
-  glibcLocales,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -16,9 +15,6 @@ buildPythonPackage (finalAttrs: {
     sha256 = "11yfkzyplizdgndy34vyd5qlmr1n5mxis3a3svxmx8fnccdvknxc";
   };
 
-  env.LC_ALL = "en_US.utf-8";
-  buildInputs = [ glibcLocales ];
-
   nativeCheckInputs = [ pytest ];
 
   checkPhase = ''
