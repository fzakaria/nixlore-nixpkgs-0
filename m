From: =?utf-8?q?=D0=92=D0=B0=D1=81=D0=B8=D0=BB=D0=B8=D0=B9_=D0=9F=D1=83=D0=BF?= =?utf-8?q?=D0=BA=D0=B8=D0=BD?= <233729641+1def52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formats: replace remarshal with yj where possible
Date: Mon, 24 Nov 2025 09:48:13 +0000
Message-ID: <464514.patch.ff7678790e31@nixpkgs.nixlore.dev>
In-Reply-To: <464514@nixpkgs.nixlore.dev>
References: <464514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464514/commits/ff7678790e31acba2e972de1670f43950c7e0bc2
X-GitHub-Login: 1def52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yj has less than a third as many build dependencies as remarshal.

nix why-depends \
  $(nix-instantiate  --expr '((import ./. {}).formats.toml {}).generate "null.toml" null') \
  $(nix-instantiate -A libbluray)
---
 pkgs/pkgs-lib/formats.nix       | 12 ++++++------
 pkgs/pkgs-lib/tests/formats.nix | 16 +++++++++-------
 2 files changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 14ca988e9c49..261a9f002809 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -213,16 +213,16 @@ optionalAttrs allowAliases aliases
       generate =
         name: value:
         pkgs.callPackage (
-          { runCommand, remarshal }:
+          { runCommand, yj }:
           runCommand name
             {
-              nativeBuildInputs = [ remarshal ];
+              nativeBuildInputs = [ yj ];
               value = builtins.toJSON value;
               passAsFile = [ "value" ];
               preferLocalBuild = true;
             }
             ''
-              json2yaml "$valuePath" "$out"
+              yj -jy <"$valuePath" >"$out"
             ''
         ) { };
 
@@ -495,16 +495,16 @@ optionalAttrs allowAliases aliases
       generate =
         name: value:
         pkgs.callPackage (
-          { runCommand, remarshal }:
+          { runCommand, yj }:
           runCommand name
             {
-              nativeBuildInputs = [ remarshal ];
+              nativeBuildInputs = [ yj ];
               value = builtins.toJSON value;
               passAsFile = [ "value" ];
               preferLocalBuild = true;
             }
             ''
-              json2toml "$valuePath" "$out"
+              yj -jt <"$valuePath" >"$out"
             ''
         ) { };
 
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index ccbda6b7086e..06e42215fc04 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -196,17 +196,17 @@ runBuildTests {
     expected = ''
       attrs:
         foo: null
-      'false': false
+      "false": false
       float: 3.141
       list:
-      - null
-      - null
-      no: no
-      'null': null
+        - null
+        - null
+      "no": "no"
+      "null": null
       path: ${./testfile}
       str: foo
-      time: 22:30:00
-      'true': true
+      time: "22:30:00"
+      "true": true
     '';
   };
 
@@ -701,6 +701,8 @@ runBuildTests {
       [attrs]
       foo = "foo"
 
+      [level1]
+      [level1.level2]
       [level1.level2.level3]
       level4 = "deep"
     '';
