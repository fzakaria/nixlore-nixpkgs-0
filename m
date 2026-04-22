From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs-lib/formats: use `yq-go` instead of `yj` for `toml.generate`
Date: Wed, 22 Apr 2026 06:34:35 +0000
Message-ID: <512271.patch.7282a7fa90d2@nixpkgs.nixlore.dev>
In-Reply-To: <512271@nixpkgs.nixlore.dev>
References: <512271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512271/commits/7282a7fa90d277c9a1c07e44d96b7255460c0d40
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats.nix       |  6 +++---
 pkgs/pkgs-lib/tests/formats.nix | 12 ++++--------
 2 files changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 9478a11f83f6..b1fd96a3b3c6 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -461,16 +461,16 @@ optionalAttrs allowAliases aliases
       generate =
         name: value:
         pkgs.callPackage (
-          { runCommand, yj }:
+          { runCommand, yq-go }:
           runCommand name
             {
-              nativeBuildInputs = [ yj ];
+              nativeBuildInputs = [ yq-go ];
               value = builtins.toJSON value;
               passAsFile = [ "value" ];
               preferLocalBuild = true;
             }
             ''
-              yj -jt < "$valuePath" > "$out"
+              ${lib.getExe yq-go} -p=json -o=toml < "$valuePath" > "$out"
             ''
         ) { };
 
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index d51b5d2f272b..393dc29d1fde 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -689,22 +689,18 @@ runBuildTests {
         2
       ];
       level1.level2.level3.level4 = "deep";
+      "x(y,z)" = "special key";
     };
     expected = ''
+      attrs = { foo = "foo" }
       false = false
       float = 3.141
       int = 10
+      level1 = { level2 = { level3 = { level4 = "deep" } } }
       list = [1, 2]
       str = "foo"
       true = true
-
-      [attrs]
-      foo = "foo"
-
-      [level1]
-      [level1.level2]
-      [level1.level2.level3]
-      level4 = "deep"
+      x(y,z) = "special key"
     '';
   };
 
