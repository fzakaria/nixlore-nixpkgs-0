From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aaaaxy: update to 1.8.34 and add Darwin support
Date: Sat, 21 Nov 2026 16:46:16 +0000
Message-ID: <521773.rc4653735077@nixpkgs.nixlore.dev>
In-Reply-To: <521773.rc4653733069@nixpkgs.nixlore.dev>
References: <521773@nixpkgs.nixlore.dev> <521773.rc4653733069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521773#discussion_r4653735077
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
> @@ -66,60 +79,96 @@ buildGoModule (finalAttrs: {
> [...]
> +      install -Dm444 aaaaxy.svg -t "$out/share/icons/hicolor/scalable/apps/"
> +      install -Dm644 aaaaxy.png -t "$out/share/icons/hicolor/128x128/apps/"
> +
> +      # Linux-specific wrappers
> +      wrapProgram $out/bin/aaaaxy \
> +        --prefix LD_LIBRARY_PATH : '${
> +          lib.makeLibraryPath [
> +            libGL

without this, on a system with no PulseAudio server the game crashes at startup with `ALSA: oto: failed to load libasound: libasound.so: cannot open shared object file`
