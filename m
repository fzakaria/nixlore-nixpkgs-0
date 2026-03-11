From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/lib/make-options-doc: fix weird indentation
Date: Wed, 11 Mar 2026 16:16:00 +0000
Message-ID: <498932.patch.324b7b71b31b@nixpkgs.nixlore.dev>
In-Reply-To: <498932@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932/commits/324b7b71b31b7c0462729b6b38e45439e9be2361
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-options-doc/default.nix | 30 +++++++++++++-------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 0547ac2980e8..f1eeed5cf921 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -221,17 +221,17 @@ rec {
         __structuredAttrs = true;
       }
       ''
-          optionsPath=$TMPDIR/options
-          printf "%s" "$options" > "$optionsPath"
-          # Export list of options in different format.
-          dst=$out/share/doc/nixos
-          mkdir -p $dst
-
-          TOUCH_IF_DB=$dst/.used-docbook \
-          python -P ${./mergeJSON.py} \
-            ${lib.optionalString warningsAreErrors "--warnings-are-errors"} \
-            $baseJSON $optionsPath \
-            > $dst/options.json
+        optionsPath=$TMPDIR/options
+        printf "%s" "$options" > "$optionsPath"
+        # Export list of options in different format.
+        dst=$out/share/doc/nixos
+        mkdir -p $dst
+
+        TOUCH_IF_DB=$dst/.used-docbook \
+        python -P ${./mergeJSON.py} \
+          ${lib.optionalString warningsAreErrors "--warnings-are-errors"} \
+          $baseJSON $optionsPath \
+          > $dst/options.json
 
         if grep /nixpkgs/nixos/modules $dst/options.json; then
           echo "The manual appears to depend on the location of Nixpkgs, which is bad"
@@ -241,10 +241,10 @@ rec {
           exit 1
         fi
 
-          brotli -9 < $dst/options.json > $dst/options.json.br
+        brotli -9 < $dst/options.json > $dst/options.json.br
 
-          mkdir -p $out/nix-support
-          echo "file json $dst/options.json" >> $out/nix-support/hydra-build-products
-          echo "file json-br $dst/options.json.br" >> $out/nix-support/hydra-build-products
+        mkdir -p $out/nix-support
+        echo "file json $dst/options.json" >> $out/nix-support/hydra-build-products
+        echo "file json-br $dst/options.json.br" >> $out/nix-support/hydra-build-products
       '';
 }
