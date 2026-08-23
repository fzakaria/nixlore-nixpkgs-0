From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stats: refactor build to data-driven Nix functions
Date: Sun, 23 Aug 2026 23:12:28 +0000
Message-ID: <542371.rc3839853371@nixpkgs.nixlore.dev>
In-Reply-To: <542371.patch.32f776c9c584@nixpkgs.nixlore.dev>
References: <542371@nixpkgs.nixlore.dev> <542371.patch.32f776c9c584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542371#discussion_r3839853371
X-GitHub-Login: 4evy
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

These configs are force-unwrapped at runtime, so this should fail during the build instead of crashing at launch:

```bash
for name in ${lib.escapeShellArgs moduleNames}; do
  cp "Modules/$name/config.plist" \
    "$app/Contents/Frameworks/$name.framework/Resources/config.plist"
done
```
