From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.anki-mac-helper: use Swift platform triple"
Date: Mon, 26 Oct 2026 12:10:53 +0000
Message-ID: <579198.patch.964fe9bf7456@nixpkgs.nixlore.dev>
In-Reply-To: <579198@nixpkgs.nixlore.dev>
References: <579198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579198/commits/964fe9bf7456c904296339cd70915bcac100f02e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 47a56e43a685dca07884ae8c512a605320775ff9.
---
 pkgs/development/python-modules/anki-mac-helper/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
index 4287f9b82303..cfc16f2d3eac 100644
--- a/pkgs/development/python-modules/anki-mac-helper/default.nix
+++ b/pkgs/development/python-modules/anki-mac-helper/default.nix
@@ -10,9 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "anki-mac-helper";
-  version = "0.1.1";
-
-  inherit (anki) src;
+  inherit (anki) version src;
   pyproject = true;
 
   sourceRoot = "${finalAttrs.src.name}/qt/mac";
