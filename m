From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] auto-multiple-choice: fix dependencies and $TEXINPUTS
Date: Tue, 06 Jan 2026 08:00:05 +0000
Message-ID: <476948.rc2664004518@nixpkgs.nixlore.dev>
In-Reply-To: <476948.rc2661370003@nixpkgs.nixlore.dev>
References: <476948@nixpkgs.nixlore.dev> <476948.rc2661370003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476948#discussion_r2664004518
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
> @@ -122,23 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    LocaleGettext
> -    PerlMagick
> -    TextCSV
> -    XMLParser
> -    XMLSimple
> -    XMLWriter
> -  ]);
> +  ++ ([ perlPackages.perl ] ++ perlDeps);

Probably a good idea, yes. I tried this and it works:

```diff
diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index 7572eebedef6..640fa3fa7fec 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -25,7 +25,7 @@
   poppler,
 }:
 let
-  perlDeps = with perlPackages; [
+  perlWithPackages = perl.withPackages(p: with p; [
     ArchiveZip
     Cairo
     CairoGObject
@@ -43,7 +43,7 @@ let
     XMLParser
     XMLSimple
     XMLWriter
-  ];
+  ]);
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "auto-multiple-choice";
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontConfigure = true;
 
   makeFlags = [
-    "PERLPATH=${perl}/bin/perl"
+    "PERLPATH=${perlWithPackages}/bin/perl"
     # We *need* to set DESTDIR as empty and use absolute paths below,
     # because the Makefile ignores PREFIX and MODSDIR is required to
     # be an absolute path to not trigger "portable distribution" check
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     wrapProgram $out/bin/auto-multiple-choice \
     ''${makeWrapperArgs[@]} \
-    --prefix PERL5LIB : "${perlPackages.makeFullPerlPath perlDeps}:"$out/share/perl5 \
+    --prefix PERL5LIB : $out/share/perl5 \
     --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
     --prefix PATH : ${
       lib.makeBinPath [
@@ -129,8 +129,8 @@ stdenv.mkDerivation (finalAttrs: {
     opencv
     pango
     poppler
-  ]
-  ++ ([ perlPackages.perl ] ++ perlDeps);
+    perlWithPackages
+  ];
 
   passthru = {
     tlType = "run";
```

Perl dependencies are available through `perlWithPackages` hence need not be added by hand to `$PERL5LIB`. We still need to set `$PERL5LIB` for Perl packages that are provided by `auto-multiple-choice`, but just for that. The package looks more readable like this (at least, it doesn't feel like "why do we have this list twice" anymore). But again, I'm a Nix noob, so I'd like someone's confirmation that this is a good idea.

That's currently a draft on top of my PR, but the approach could replace completely e70b90d6f418e4290b07ee93b241f33c47922a01 (I'll rebase -i/fixup into it if people think it's a good idea).
