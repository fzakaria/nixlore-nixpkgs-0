From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: fix debug logging as per #486164
Date: Wed, 04 Mar 2026 02:17:12 +0000
Message-ID: <492300.rc2881435857@nixpkgs.nixlore.dev>
In-Reply-To: <492300.patch.2385bb1e2bc4@nixpkgs.nixlore.dev>
References: <492300@nixpkgs.nixlore.dev> <492300.patch.2385bb1e2bc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492300#discussion_r2881435857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
> @@ -48,7 +48,8 @@ appimageTools.wrapAppImage {
>      . ${makeWrapper}/nix-support/setup-hook
>      wrapProgram $out/bin/beeper \
>        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update" \
> -      --set APPIMAGE beeper
> +      --set APPIMAGE beeper \
> +      --run 'exec >/dev/null' # as recommended in #486164

```suggestion
      --run 'exec >/dev/null' # void noise stdout, logs are written to a file anyway
```
