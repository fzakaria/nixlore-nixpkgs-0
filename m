From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/update.nix: add team argument
Date: Sat, 13 Jun 2026 06:02:30 +0000
Message-ID: <531248.patch.b26df0add817@nixpkgs.nixlore.dev>
In-Reply-To: <531248@nixpkgs.nixlore.dev>
References: <531248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531248/commits/b26df0add817d8f39b25c29305fa74ff07e8f20a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be very helpful for the NGI project!

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 maintainers/scripts/update.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
index ca231c9e735a..1c2023dd5719 100644
--- a/maintainers/scripts/update.nix
+++ b/maintainers/scripts/update.nix
@@ -8,6 +8,7 @@
 {
   package ? null,
   maintainer ? null,
+  team ? null,
   predicate ? null,
   get-script ? pkg: pkg.updateScript or null,
   path ? null,
@@ -114,6 +115,28 @@ let
   packagesWithUpdateScriptMatchingPredicate =
     cond: packagesWith (path: pkg: (get-script pkg != null) && cond path pkg);
 
+  # Recursively find all packages in `pkgs` with updateScript by given team.
+  packagesWithUpdateScriptAndTeam =
+    team':
+    let
+      team =
+        if !builtins.hasAttr team' lib.teams then
+          throw "Team with name `${team'} does not exist in `maintainers/team-list.nix`."
+        else
+          builtins.getAttr team' lib.teams;
+    in
+    packagesWithUpdateScriptMatchingPredicate (
+      path: pkg:
+      (
+        if builtins.hasAttr "teams" pkg.meta then
+          (
+            if builtins.isList pkg.meta.teams then builtins.elem team pkg.meta.teams else team == pkg.meta.teams
+          )
+        else
+          false
+      )
+    );
+
   # Recursively find all packages in `pkgs` with updateScript by given maintainer.
   packagesWithUpdateScriptAndMaintainer =
     maintainer':
@@ -175,6 +198,8 @@ let
       packagesWithUpdateScriptMatchingPredicate predicate pkgs
     else if maintainer != null then
       packagesWithUpdateScriptAndMaintainer maintainer pkgs
+    else if team != null then
+      packagesWithUpdateScriptAndTeam team pkgs
     else if path != null then
       packagesWithUpdateScript path pkgs
     else
@@ -188,6 +213,10 @@ let
     to run all update scripts for all packages that lists \`garbas\` as a maintainer
     and have \`updateScript\` defined, or:
 
+        % nix-shell maintainers/scripts/update.nix --argstr team ngi
+
+    to run update script for a specific team, or
+
         % nix-shell maintainers/scripts/update.nix --argstr package nautilus
 
     to run update script for specific package, or
