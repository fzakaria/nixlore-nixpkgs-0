From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] auto-multiple-choice: fix dependencies and $TEXINPUTS
Date: Mon, 05 Jan 2026 13:04:30 +0000
Message-ID: <476948.rc2661435179@nixpkgs.nixlore.dev>
In-Reply-To: <476948.rc2661370003@nixpkgs.nixlore.dev>
References: <476948@nixpkgs.nixlore.dev> <476948.rc2661370003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476948#discussion_r2661435179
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

Actually, if you're referring to `PerlPackages.perl`, I'm not sure this is actually needed. If I apply this

```diff
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     pango
     poppler
   ]
-  ++ ([ perlPackages.perl ] ++ perlDeps);
+  ++ perlDeps;
 
   passthru = {
     tlType = "run";
```

the package still builds and seems to execute fine (I didn't do any heavy testing though, and I'm not confident enough to actually propose to remove this...).
