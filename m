From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/nixos: fixup module chapters includes
Date: Fri, 11 Sep 2026 08:10:50 +0000
Message-ID: <562207.patch.020dd6427be1@nixpkgs.nixlore.dev>
In-Reply-To: <562207@nixpkgs.nixlore.dev>
References: <562207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562207/commits/020dd6427be1b3d41b120e9f9f2073bc3eaa3daf
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix | 14 +++++++++-----
 nixos/doc/manual/nav.json    |  4 +---
 2 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 3d97a551de17..18ff9b56abbd 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -103,12 +103,16 @@ let
 
     cp -r ${../../../doc/release-notes} ./release-notes-nixpkgs
 
+    cp ${./nav.json} nav.json
+
     substituteInPlace ./manual.md \
       --replace-fail '@NIXOS_VERSION@' "${version}"
-    substituteInPlace ./configuration/configuration.md \
+    substituteInPlace ./nav.json \
       --replace-fail \
-          '@MODULE_CHAPTERS@' \
-          ${escapeShellArg (concatMapStringsSep "\n" (p: "${p.value}") config.meta.doc)}
+          '"@MODULE_CHAPTERS@"' \
+          ${escapeShellArg (
+            concatMapStringsSep ",\n" (p: ''{ "file": "${p.value}" }'') config.meta.doc
+          )}
     substituteInPlace ./nixos-options.md \
       --replace-fail \
         '@NIXOS_OPTIONS_JSON@' \
@@ -200,10 +204,10 @@ rec {
           --script ./highlightjs/loader.js \
           --script ./anchor.min.js \
           --script ./anchor-use.js \
-          --sidebar-depth 2 \
+          --sidebar-depth 3 \
           --header ${./header.html}\
           --no-navheader \
-          --experimental-config ${./nav.json} \
+          --experimental-config nav.json \
           ./manual.md \
           $dst/${common.indexPath}
 
diff --git a/nixos/doc/manual/nav.json b/nixos/doc/manual/nav.json
index 0d8d436fef70..91bd93a503d0 100644
--- a/nixos/doc/manual/nav.json
+++ b/nixos/doc/manual/nav.json
@@ -185,9 +185,7 @@
         {
           "file": "configuration/subversion.chapter.md"
         },
-        {
-          "file": "configuration/@MODULE_CHAPTERS@"
-        },
+        "@MODULE_CHAPTERS@",
         {
           "label": "Profiles",
           "id": "ch-profiles",
