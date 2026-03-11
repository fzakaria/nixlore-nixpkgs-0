From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/lib/make-options-doc: use structuredAttrs more structurally
Date: Wed, 11 Mar 2026 16:16:01 +0000
Message-ID: <498932.patch.a64df99abac4@nixpkgs.nixlore.dev>
In-Reply-To: <498932@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932/commits/a64df99abac40e6fc17e599170f71e03b9794257
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-options-doc/default.nix  | 8 +++-----
 nixos/lib/make-options-doc/mergeJSON.py | 8 ++++----
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index f1eeed5cf921..309a28b2b660 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -214,15 +214,14 @@ rec {
           pkgs.brotli
           pkgs.python3
         ];
-        options = builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix);
+        options = optionsNix;
         # merge with an empty set if baseOptionsJSON is null to run markdown
         # processing on the input options
-        baseJSON = if baseOptionsJSON == null then builtins.toFile "base.json" "{}" else baseOptionsJSON;
+        baseOptionsPath =
+          if baseOptionsJSON == null then builtins.toFile "base.json" "{}" else baseOptionsJSON;
         __structuredAttrs = true;
       }
       ''
-        optionsPath=$TMPDIR/options
-        printf "%s" "$options" > "$optionsPath"
         # Export list of options in different format.
         dst=$out/share/doc/nixos
         mkdir -p $dst
@@ -230,7 +229,6 @@ rec {
         TOUCH_IF_DB=$dst/.used-docbook \
         python -P ${./mergeJSON.py} \
           ${lib.optionalString warningsAreErrors "--warnings-are-errors"} \
-          $baseJSON $optionsPath \
           > $dst/options.json
 
         if grep /nixpkgs/nixos/modules $dst/options.json; then
diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
index f6dd81d0f780..76c9c6ba0523 100644
--- a/nixos/lib/make-options-doc/mergeJSON.py
+++ b/nixos/lib/make-options-doc/mergeJSON.py
@@ -43,14 +43,14 @@ def unpivot(options: Dict[Key, Option]) -> Dict[str, JSON]:
     return result
 
 warningsAreErrors = False
-optOffset = 0
 for arg in sys.argv[1:]:
     if arg == "--warnings-are-errors":
-        optOffset += 1
         warningsAreErrors = True
 
-options = pivot(json.load(open(sys.argv[1 + optOffset], 'r')))
-overrides = pivot(json.load(open(sys.argv[2 + optOffset], 'r')))
+attrs = json.load(open(os.environ["NIX_ATTRS_JSON_FILE"], 'r'))
+
+options = pivot(json.load(open(attrs['baseOptionsPath'], 'r')))
+overrides = pivot(attrs['options'])
 
 # merge both descriptions
 for (k, v) in overrides.items():
