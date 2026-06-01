From: "duckysocks22" <duckysocks22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Mon, 01 Jun 2026 19:52:36 +0000
Message-ID: <521460.c4595965247@nixpkgs.nixlore.dev>
In-Reply-To: <521460@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#issuecomment-4595965247
X-GitHub-Login: duckysocks22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> code overall lgtm, the bump to a supported Electron version is also nice.
> 
> The only remaining item is the usage of `electron_42-bin`.
> 
> `electron_42` (will be available after a rebase on master) would be preferred. It even has a directly usable `.dist` attribute, you can use it via (see `gridtracker2` or `element-desktop` as inspirations):
> 
> ```nix
> { electron_42, ... }:
> {
>   buildInputs = [...] ++ electron_42.unwrapped.buildInputs;
>     postPatch = ''
>     [ ... ]
>     cp -r ${electron_42.dist} electron-dist
>     chmod -R u+w electron-dist
>     yq -i -y ".electronDist = \"$PWD/electron-dist\" |
>          del(.linux.target) |
>          .linux.target = [\"dir\"]" $PWD/packages/desktop/electron-builder.yml
>     '';
> 
>    [...]
>   installPhase = ''
>   [...]
>       makeWrapper $out/lib/greenlight/greenlight-desktop $out/bin/greenlight \
>       --add-flags "--no-sandbox \''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
>       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
>       --inherit-argv0
>   [...]
> '';
> }
> ```
> 
> I did have some problems locally though with the chromium sandbox here and had to add the `--no-sandbox` arg to the wrapper. This can probably be omitted and appears to be similiar to #121694.

I applied the code snippet you included and everything seemed to remain function so I have pushed that change!
