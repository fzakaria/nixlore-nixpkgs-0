From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dictDBCollector: support packages bundling multiple dictionaries
Date: Tue, 23 Jun 2026 17:50:16 +0000
Message-ID: <534679.patch.909a193d5518@nixpkgs.nixlore.dev>
In-Reply-To: <534679@nixpkgs.nixlore.dev>
References: <534679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534679/commits/909a193d5518d03ce2adcb5db53c847a3ca4b73c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The collector assumed each dictlist entry contained exactly one
dictionary, recovering the basename with `i=$(ls "$j"/*.index)`. A
package shipping several dictionaries (e.g. dictdDBs.mueller_eng2rus_pkg,
which bundles abbrev/base/dict/geo/names) therefore collapsed five index
paths into a single broken string, failing the build with a bogus `cat`.

Process every .index file in a directory reference instead, registering
each dictionary under its own basename. Single-dictionary packages keep
their previous database name, so existing configurations are unaffected.

Extend the NixOS test with mueller_eng2rus_pkg as a regression guard.

Closes #29149

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 nixos/tests/dictd.nix                    |  9 +++++
 pkgs/servers/dict/dictd-db-collector.nix | 45 ++++++++++++++++--------
 2 files changed, 40 insertions(+), 14 deletions(-)

diff --git a/nixos/tests/dictd.nix b/nixos/tests/dictd.nix
index 83faf870711f..09d68ce678ed 100644
--- a/nixos/tests/dictd.nix
+++ b/nixos/tests/dictd.nix
@@ -13,6 +13,9 @@
         DBs = with pkgs.dictdDBs; [
           jpn2eng
           eng2jpn
+          # A single package bundling several dictionaries; the collector must
+          # register every one of them. Regression test for #29149.
+          mueller_eng2rus_pkg
         ];
       };
     };
@@ -25,5 +28,11 @@
     machine.succeed("dict --dbs | grep '${pkgs.dictdDBs.jpn2eng.name}'")
     machine.succeed("dict -d '${pkgs.dictdDBs.jpn2eng.name}' 例え | grep example")
     machine.succeed("dict -d '${pkgs.dictdDBs.eng2jpn.name}' example | grep 例え")
+
+    # The bundled mueller-eng-rus package ships multiple databases; check that
+    # each one was registered and is queryable.
+    machine.succeed("dict --dbs | grep mueller-base")
+    machine.succeed("dict --dbs | grep mueller-abbrev")
+    machine.succeed("dict -d mueller-base time")
   '';
 }
diff --git a/pkgs/servers/dict/dictd-db-collector.nix b/pkgs/servers/dict/dictd-db-collector.nix
index f8555126205f..131c2280bbed 100644
--- a/pkgs/servers/dict/dictd-db-collector.nix
+++ b/pkgs/servers/dict/dictd-db-collector.nix
@@ -37,20 +37,12 @@
       cd $out/share/dictd
       echo "${databases}" >databases.names
       echo "${accessSection}" > dictd.conf
-      for j in ${toString link_arguments}; do
-        name="$(egrep '  '"$j"\$ databases.names)"
-        name=''${name%  $j}
-        if test -d "$j"; then
-          if test -d "$j"/share/dictd ; then
-            echo "Got store path $j"
-            j="$j"/share/dictd
-          fi
-          echo "Directory reference: $j"
-          i=$(ls "$j""/"*.index)
-          i="''${i%.index}";
-        else
-          i="$j";
-        fi
+
+      # Process a single dictionary given its basename (path without the
+      # .index/.dict[.dz] extension) and the database name to register it under.
+      processDict() {
+        local i="$1" name="$2"
+        local locale base source_date
         echo "Basename is $i"
         locale=$(cat "$(dirname "$i")"/locale)
         base="$(basename "$i")"
@@ -74,6 +66,31 @@
         echo "  index_word $out/share/dictd/$base.word" >> dictd.conf
         echo "  index_suffix $out/share/dictd/$base.suffix" >> dictd.conf
         echo "}" >> dictd.conf
+      }
+
+      for j in ${toString link_arguments}; do
+        name="$(egrep '  '"$j"\$ databases.names)"
+        name=''${name%  $j}
+        if test -d "$j"; then
+          if test -d "$j"/share/dictd ; then
+            echo "Got store path $j"
+            j="$j"/share/dictd
+          fi
+          echo "Directory reference: $j"
+          # A directory may contain several dictionaries (e.g. the bundled
+          # mueller-eng-rus database ships abbrev/base/dict/geo/names), so
+          # process every .index file rather than assuming there is only one.
+          indexes=("$j"/*.index)
+          if test "''${#indexes[@]}" -eq 1; then
+            processDict "''${indexes[0]%.index}" "$name"
+          else
+            for idx in "''${indexes[@]}"; do
+              processDict "''${idx%.index}" "$(basename "''${idx%.index}")"
+            done
+          fi
+        else
+          processDict "$j" "$name"
+        fi
       done
     '';
 
