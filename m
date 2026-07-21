From: "Nadja Yang" <nadja@njy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.ppx_css: fix build with sedlex >= 3.5
Date: Tue, 21 Jul 2026 04:46:46 +0000
Message-ID: <544069.patch.0ac417076639@nixpkgs.nixlore.dev>
In-Reply-To: <544069@nixpkgs.nixlore.dev>
References: <544069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544069/commits/0ac41707663949ba068cd71462a0c31cfe6b6348
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sedlex 3.5 rejects character-literal intervals with non-ASCII
endpoints under its default ASCII and its UTF-8 encodings
(https://github.com/ocaml-community/sedlex/pull/127, commit
c7605dab330cee27b66a3546b97ae98be0bdcbb7, released in 3.5, 2025-05-29):
https://github.com/ocaml-community/sedlex/blob/59843681a260991141b204e9a3c35e7780a80248/src/syntax/ppx_sedlex.ml#L427-L442
The CSS parser vendored in ppx_css v0.17.0 defines one such interval,

    let non_ascii = [%sedlex.regexp? '\160' .. '\255']

https://github.com/janestreet/ppx_css/blob/56712909c53925a546d83ff4ad63311327df4237/vendor/css_parser/src/lexer.ml#L96
and no longer compiles against nixpkgs' sedlex 3.7:

    Error: Sedlex: this pattern is not a valid ASCII interval regexp

Respell the interval as code points, 0xA0 .. 0xFF: integer-endpoint
intervals pass through unrestricted and denote the same character set:
https://github.com/ocaml-community/sedlex/blob/59843681a260991141b204e9a3c35e7780a80248/src/syntax/ppx_sedlex.ml#L443-L447
Drop the broken marker added alongside the sedlex 3.4 -> 3.6 bump
(https://github.com/NixOS/nixpkgs/pull/415489).

Upstream ppx_css master rewrote the vendored parser (non_ascii is now
Compl of a Latin1-wrapped range in css_parser/lexer/ident.ml) and
targets sedlex >= 3.6, ppxlib < 0.36 and js_of_ocaml >= 6.0.0, but no
release exists after v0.17.0 (https://opam.ocaml.org/packages/ppx_css/),
so carry the one-line respelling as a patch:
https://github.com/janestreet/ppx_css/blob/52f84fe6bdf6c762d64429db7f7a082051b23ff5/css_parser/lexer/ident.ml#L9-L10
https://github.com/janestreet/ppx_css/blob/52f84fe6bdf6c762d64429db7f7a082051b23ff5/ppx_css.opam#L30-L31
https://github.com/janestreet/ppx_css/blob/52f84fe6bdf6c762d64429db7f7a082051b23ff5/ppx_css.opam#L34-L35

Assisted-by: Claude Code (Claude Fable 5)
Co-Authored-By: Claude Fable 5 <noreply@anthropic.com>
---
 .../ocaml-modules/janestreet/0.17.nix         |  3 ++-
 .../janestreet/ppx_css_sedlex_3_5.patch       | 24 +++++++++++++++++++
 2 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/ppx_css_sedlex_3_5.patch

diff --git a/pkgs/development/ocaml-modules/janestreet/0.17.nix b/pkgs/development/ocaml-modules/janestreet/0.17.nix
index 23dcd03452ff..6930d423a11e 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.17.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.17.nix
@@ -1181,6 +1181,8 @@ with self;
   ppx_css = janePackage {
     pname = "ppx_css";
     hash = "sha256-mzLMVtNTy9NrVaNgsRa+oQynxXnh2qlHJCfr3FLFJ2I=";
+    # sedlex ≥ 3.5 rejects non-ASCII character-literal intervals
+    patches = [ ./ppx_css_sedlex_3_5.patch ];
     meta.description = "PPX that takes in css strings and produces a module for accessing the unique names defined within";
     propagatedBuildInputs = [
       async
@@ -1193,7 +1195,6 @@ with self;
       sedlex
       virtual_dom
     ];
-    meta.broken = true; # Not compatible with sedlex > 3.4
   };
 
   ppx_csv_conv = janePackage {
diff --git a/pkgs/development/ocaml-modules/janestreet/ppx_css_sedlex_3_5.patch b/pkgs/development/ocaml-modules/janestreet/ppx_css_sedlex_3_5.patch
new file mode 100644
index 000000000000..b98d59657af5
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/ppx_css_sedlex_3_5.patch
@@ -0,0 +1,24 @@
+Make the vendored CSS lexer compatible with sedlex >= 3.5.
+
+sedlex 3.5 restricts character-literal intervals to ASCII endpoints
+(https://github.com/ocaml-community/sedlex/pull/127, commit
+c7605dab330cee27b66a3546b97ae98be0bdcbb7, released in 3.5):
+'\160' .. '\255' is now rejected with
+"this pattern is not a valid ASCII interval regexp".  Respell the
+interval using code points, which sedlex accepts for any range and
+which denotes exactly the same character set.
+
+Upstream ppx_css master (unreleased) has restructured the vendored
+parser and defines non_ascii as the complement of the ASCII range
+instead; this minimal respelling keeps v0.17.0 semantics unchanged.
+
+--- a/vendor/css_parser/src/lexer.ml
++++ b/vendor/css_parser/src/lexer.ml
+@@ -93,7 +93,7 @@
+ let ws = [%sedlex.regexp? Star white_space]
+ let hex_digit = [%sedlex.regexp? '0' .. '9' | 'a' .. 'f' | 'A' .. 'F']
+ let digit = [%sedlex.regexp? '0' .. '9']
+-let non_ascii = [%sedlex.regexp? '\160' .. '\255']
++let non_ascii = [%sedlex.regexp? 0xA0 .. 0xFF]
+ let up_to_6_hex_digits = [%sedlex.regexp? Rep (hex_digit, 1 .. 6)]
+ let unicode = [%sedlex.regexp? '\\', up_to_6_hex_digits, Opt white_space]
