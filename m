From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] maintainers/scripts/coverage.nix: include attrPath
Date: Wed, 10 Jun 2026 00:56:21 +0000
Message-ID: <530162.patch.889817a37c32@nixpkgs.nixlore.dev>
In-Reply-To: <530162@nixpkgs.nixlore.dev>
References: <530162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530162/commits/889817a37c32c4fb5a5839d58d5000be3650b7eb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 maintainers/scripts/coverage.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/maintainers/scripts/coverage.nix b/maintainers/scripts/coverage.nix
index 0cd5da4a2d47..64fe7d14bc99 100644
--- a/maintainers/scripts/coverage.nix
+++ b/maintainers/scripts/coverage.nix
@@ -206,20 +206,20 @@ let
   helpText = ''
     Please run:
 
-        % nix-shell maintainers/scripts/update.nix --argstr maintainer garbas
+        % nix-shell maintainers/scripts/coverage.nix --argstr maintainer garbas
 
     to run all update scripts for all packages that lists \`garbas\` as a maintainer
     and have \`updateScript\` defined, or:
 
-        % nix-shell maintainers/scripts/update.nix --argstr package nautilus
+        % nix-shell maintainers/scripts/coverage.nix --argstr package nautilus
 
     to run update script for specific package, or
 
-        % nix-shell maintainers/scripts/update.nix --arg predicate '(path: pkg: pkg.updateScript.name or null == "gnome-update-script")'
+        % nix-shell maintainers/scripts/coverage.nix --arg predicate '(path: pkg: pkg.updateScript.name or null == "gnome-update-script")'
 
     to run update script for all packages matching given predicate, or
 
-        % nix-shell maintainers/scripts/update.nix --argstr path gnome
+        % nix-shell maintainers/scripts/coverage.nix --argstr path gnome
 
     to run update script for all package under an attribute path.
 
@@ -247,10 +247,8 @@ let
   # Transform a matched package into an object for update.py.
   packageData =
     { package, attrPath }:
-    let
-      updateScript = get-script package;
-    in
     lib.filterAttrsRecursive (_: v: v != { }) {
+      package = attrPath;
       name = package.name;
       pname = lib.getName package;
       version = lib.getVersion package;
