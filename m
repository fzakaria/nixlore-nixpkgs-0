From: "TyceHerrman" <TyceHerrman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Mon, 24 Aug 2026 13:13:54 +0000
Message-ID: <542371.rc3843769451@nixpkgs.nixlore.dev>
In-Reply-To: <542371.rc3839853371@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev> <542371.rc3839853371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371#discussion_r3843769451
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
> @@ -319,24 +328,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      find "Stats/Supporting Files" -name '*.lproj' -type d -exec cp -r {} "$app/Contents/Resources/" \;
> 
>      # Copy module config plists into each framework's Resources
> -    for mod in ${lib.concatStringsSep " " modules}; do
> -      if [ -f "Modules/$mod/config.plist" ]; then
> -        cp "Modules/$mod/config.plist" "$app/Contents/Frameworks/$mod.framework/Resources/config.plist"
> +    ${lib.concatMapStrings (name: ''
> +      if [ -f "Modules/${name}/config.plist" ]; then

Addressed in dc807d76127a. Every module config is now copied unconditionally, so a missing input fails the build. The derivation succeeds and the final app contains all ten module `config.plist` files.
