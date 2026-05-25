From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/make-options-doc: use structuredAttrs instead of passAsFile
Date: Mon, 25 May 2026 15:44:50 +0000
Message-ID: <498932.rc3298989664@nixpkgs.nixlore.dev>
In-Reply-To: <498932.rc3094576518@nixpkgs.nixlore.dev>
References: <498932@nixpkgs.nixlore.dev> <498932.rc3094576518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498932#discussion_r3298989664
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -214,22 +214,24 @@ rec {
>            pkgs.brotli
>            pkgs.python3
>          ];
> -        passAsFile = [ "options" ];
>          options = builtins.unsafeDiscardStringContext (builtins.toJSON optionsNix);

Tested with:

Test patch
```diff
diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 95752549f3cd..d256ce2a9615 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -196,6 +196,9 @@ rec {
         nativeBuildInputs = [ pkgs.nixos-render-docs ];
         # For overriding
         extraArgs = [ ];
+        passthru = {
+          inherit optionsJSON;
+        };
       }
       ''
         nixos-render-docs -j $NIX_BUILD_CORES options commonmark \
@@ -207,6 +210,16 @@ rec {
       '';
 
   optionsJSON =
+    let
+      expected = pkgs.runCommand "expected-input" { } ''
+        echo "expected input is building"
+        touch $out
+      '';
+      unexpected = pkgs.runCommand "unexpected-input" { } ''
+        echo "unexpected input is building!"
+        exit 1
+      '';
+    in
     pkgs.runCommand "options.json"
       {
         meta.description = "List of NixOS options in JSON format";
@@ -214,18 +227,24 @@ rec {
           pkgs.brotli
           pkgs.python3
         ];
-        options = optionsNix;
+        options = builtins.mapAttrs (
+          _: v: v // { description = v.description + "${unexpected}"; }
+        ) optionsNix;
         # merge with an empty set if baseOptionsJSON is null to run markdown
         # processing on the input options
         baseOptionsPath =
           if baseOptionsJSON == null then builtins.toFile "base.json" "{}" else baseOptionsJSON;
         __structuredAttrs = true;
+        # Prevent accidental derivation references in `options` from leaking into the docs.
+        unsafeDiscardReferences.out = true;
       }
       ''
         # Export list of options in different format.
         dst=$out/share/doc/nixos
         mkdir -p $dst
 
+        # expected: ${expected}
+
         TOUCH_IF_DB=$dst/.used-docbook \
         python ${./mergeJSON.py} \
           ${lib.optionalString warningsAreErrors "--warnings-are-errors"} \
```
and both `expected-input` (embedded in the buildscript) and `unexpected-input` are built:
```shell
$ nix-build --dry-run -A tests.nixosOptionsDoc.commonMark.commonMarkDefault.optionsJSON
these 40 derivations will be built:
  /nix/store/2py3y4fv528fc13hlnpcxfy6vricr5fg-expected-input.drv
  /nix/store/8i5w06y9lrr4dfxdwkkl1mcrf8b0jiwa-unexpected-input.drv
  /nix/store/5zkh1a8yg3n56w1bwckwkmhszl9wq19l-options.json.drv
  (others omitted)
```
So some of my assumptions seem to be off.
