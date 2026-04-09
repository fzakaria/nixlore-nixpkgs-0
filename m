From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcl.tclRequiresCheckHook: use structuredAttrs... structurally
Date: Thu, 09 Apr 2026 10:58:40 +0000
Message-ID: <508285.patch.ba7be2f0512d@nixpkgs.nixlore.dev>
In-Reply-To: <508285@nixpkgs.nixlore.dev>
References: <508285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508285/commits/ba7be2f0512d71474b2ee5715b886efb3321dd3c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserve the structure of tclRequiresCheck when using structuredAttrs
instead of relying on it being a space-separated string.
Shouldn't be necessary since package names don't usually contain spaces
or braces, but you never know.
---
 .../tcl/tcl-requires-check-hook.sh            | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/tcl-requires-check-hook.sh b/pkgs/development/interpreters/tcl/tcl-requires-check-hook.sh
index 9cf55c1f72c2..76c5901f2a33 100644
--- a/pkgs/development/interpreters/tcl/tcl-requires-check-hook.sh
+++ b/pkgs/development/interpreters/tcl/tcl-requires-check-hook.sh
@@ -5,9 +5,28 @@ tclRequiresCheckPhase () {
     echo "Executing tclRequiresCheckPhase"
 
     if [ -n "$tclRequiresCheck" ]; then
-        echo "Check whether the following packages can be required: ${tclRequiresCheck[*]}"
         export TCLLIBPATH="$out/lib $TCLLIBPATH" # Redundant if tcl-package-hook is also used
-        tclRequiresCheck="${tclRequiresCheck[@]}" tclsh <<<'exit [catch {foreach req $env(tclRequiresCheck) {package require $req}}]'
+        tclsh <<'EOF'
+          if {[info exists env(NIX_ATTRS_JSON_FILE)]} {
+            set nix_attrs_json_file [open $env(NIX_ATTRS_JSON_FILE)]
+            set nix_attrs_json [read $nix_attrs_json_file]
+            close $nix_attrs_json_file
+            # Normally we'd use one of tcllib/tdom/rl_json/yajl-tcl to parse JSON,
+            # however we don't want to introduce a circular dependency,
+            # so we rely on the JSON capabilities of the builtin sqlite package
+            # https://wiki.tcl-lang.org/page/SQLite+extension+JSON1
+            package require sqlite3
+            sqlite3 db :memory: -readonly 1
+            set packages_to_check [db eval {
+              select value from json_each(jsonb_extract($nix_attrs_json, '$.tclRequiresCheck'))
+            }]
+            db close
+          } else {
+            set packages_to_check $env(tclRequiresCheck)
+          }
+          puts "Check whether the following packages can be required: $packages_to_check"
+          exit [catch {foreach pkg $packages_to_check {package require $pkg}}]
+EOF
     fi
 }
 
