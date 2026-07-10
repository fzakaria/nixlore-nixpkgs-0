From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bundlerApp: format after transitioning to stdenvNoCC.mkDerivation
Date: Fri, 10 Jul 2026 07:45:42 +0000
Message-ID: <540237.patch.c69407ef642e@nixpkgs.nixlore.dev>
In-Reply-To: <540237@nixpkgs.nixlore.dev>
References: <540237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540237/commits/c69407ef642e4f1de51e3bedef8ae677dbe27767
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/bundler-app/default.nix      | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
index 78e5eccd8005..79465f09153c 100644
--- a/pkgs/development/ruby-modules/bundler-app/default.nix
+++ b/pkgs/development/ruby-modules/bundler-app/default.nix
@@ -83,33 +83,33 @@ stdenvNoCC.mkDerivation (
   // {
     inherit (basicEnv) name;
     buildCommand = ''
-  mkdir -p $out/bin
-  ${(lib.concatMapStrings (x: "ln -s '${basicEnv}/bin/${x}' $out/bin/${x};\n") exes)}
-  ${
-    (lib.concatMapStrings (
-      s:
-      "makeWrapper $out/bin/$(basename ${s}) $srcdir/${s} "
-      + "--set BUNDLE_GEMFILE ${basicEnv.confFiles}/Gemfile "
-      + "--unset BUNDLE_PATH "
-      + "--set BUNDLE_FROZEN 1 "
-      + "--set GEM_HOME ${basicEnv}/${ruby.gemPath} "
-      + "--set GEM_PATH ${basicEnv}/${ruby.gemPath} "
-      + "--chdir \"$srcdir\";\n"
-    ) scripts)
-  }
+      mkdir -p $out/bin
+      ${(lib.concatMapStrings (x: "ln -s '${basicEnv}/bin/${x}' $out/bin/${x};\n") exes)}
+      ${
+        (lib.concatMapStrings (
+          s:
+          "makeWrapper $out/bin/$(basename ${s}) $srcdir/${s} "
+          + "--set BUNDLE_GEMFILE ${basicEnv.confFiles}/Gemfile "
+          + "--unset BUNDLE_PATH "
+          + "--set BUNDLE_FROZEN 1 "
+          + "--set GEM_HOME ${basicEnv}/${ruby.gemPath} "
+          + "--set GEM_PATH ${basicEnv}/${ruby.gemPath} "
+          + "--chdir \"$srcdir\";\n"
+        ) scripts)
+      }
 
-  ${lib.optionalString installManpages ''
-    for section in {1..9}; do
-      mandir="$out/share/man/man$section"
+      ${lib.optionalString installManpages ''
+        for section in {1..9}; do
+          mandir="$out/share/man/man$section"
 
-      # See: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem/default.nix#L184-L200
-      # See: https://github.com/rubygems/rubygems/blob/7a7b234721c375874b7e22b1c5b14925b943f04e/bundler/lib/bundler.rb#L285-L291
-      find -L ${basicEnv}/${ruby.gemPath}/${
-        lib.optionalString (basicEnv.gemType == "git" || basicEnv.gemType == "url") "bundler/"
-      }gems/${basicEnv.name} \( -wholename "*/man/*.$section" -o -wholename "*/man/man$section/*.$section" \) -print -execdir mkdir -p $mandir \; -execdir cp '{}' $mandir \;
-    done
-    compressManPages "''${!outputMan}"
-  ''}
+          # See: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem/default.nix#L184-L200
+          # See: https://github.com/rubygems/rubygems/blob/7a7b234721c375874b7e22b1c5b14925b943f04e/bundler/lib/bundler.rb#L285-L291
+          find -L ${basicEnv}/${ruby.gemPath}/${
+            lib.optionalString (basicEnv.gemType == "git" || basicEnv.gemType == "url") "bundler/"
+          }gems/${basicEnv.name} \( -wholename "*/man/*.$section" -o -wholename "*/man/man$section/*.$section" \) -print -execdir mkdir -p $mandir \; -execdir cp '{}' $mandir \;
+        done
+        compressManPages "''${!outputMan}"
+      ''}
     '';
   }
 )
