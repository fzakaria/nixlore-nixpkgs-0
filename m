From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] python3Packages.inkex: disable updateScript
Date: Wed, 18 Nov 2026 17:49:01 +0000
Message-ID: <590011.patch.23874b7e6c02@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/23874b7e6c02a5c015544dd49858b2e967816fd0
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version and src come from inkscape, so the default nix-update script on this package fails and cannot update it. It is updated with inkscape. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/development/python-modules/inkex/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/inkex/default.nix b/pkgs/development/python-modules/inkex/default.nix
index 8b1a9e5a2f05..d4f85d4cc754 100644
--- a/pkgs/development/python-modules/inkex/default.nix
+++ b/pkgs/development/python-modules/inkex/default.nix
@@ -103,6 +103,9 @@ buildPythonPackage {
       --replace-fail 'scour = "^0.37"' 'scour = ">=0.37"'
   '';
 
+  # The version and src come from inkscape, nix-update on this package cannot update them
+  passthru.updateScript = null;
+
   meta = {
     description = "Library for manipulating SVG documents which is the basis for Inkscape extensions";
     homepage = "https://gitlab.com/inkscape/extensions";
