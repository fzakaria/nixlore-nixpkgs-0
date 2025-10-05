From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: build librespot fork
Date: Sun, 05 Oct 2025 17:42:10 +0000
Message-ID: <447147.rc2404588006@nixpkgs.nixlore.dev>
In-Reply-To: <447147.r3302477525@nixpkgs.nixlore.dev>
References: <447147@nixpkgs.nixlore.dev> <447147.r3302477525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447147#discussion_r2404588006
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/librespot-ma.nix b/pkgs/by-name/mu/music-assistant/librespot-ma.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pkg-config,
> +  makeWrapper,
> +  openssl,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "librespot";
> +  version = "ma-fork";

This needs to be a version as defined by <https://github.com/NixOS/nixpkgs/blob/325345dfb6125335213fbb81585ffe0745d1d588/pkgs/README.md#versioning>.

Given the fork is based on `0.6.0` with occasional cherry-picks from newer `librespot` versions, the following should be used instead:
```suggestion
  version = "0.6.0-unstable-2025-08-10";
```
