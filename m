From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digilent: init waveforms and adept
Date: Sat, 29 Aug 2026 20:06:06 +0000
Message-ID: <557780.c5464610445@nixpkgs.nixlore.dev>
In-Reply-To: <557780@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780#issuecomment-5464610445
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ShowhyT Is this the proper way to make the derivation src platform dependent?
> 
> ```nix
>   src =
>     if stdenv.hostPlatform.isx86_64 then
>       fetchurl {
>         url = "https://example.com/foo-x86_64.tar.gz";
>         hash = "sha256-...";
>       }
>     else if stdenv.hostPlatform.isAarch64 then
>       fetchurl {
>         url = "https://example.com/foo-aarch64.tar.gz";
>         hash = "sha256-...";
>       }
>     else
>       throw "Unsupported architecture: ${stdenv.hostPlatform.system}";
> ```
It's up to you, but you can check out a couple of idiomatic examples in Nixpkgs for reference. Obsidian handles it like this:
https://github.com/NixOS/nixpkgs/blob/bf330fc598f979418f9d2bca8cee47dab2a8a3f4/pkgs/by-name/ob/obsidian/package.nix#L40-L59

Alternatively, you could follow this pattern:
https://github.com/NixOS/nixpkgs/blob/bf330fc598f979418f9d2bca8cee47dab2a8a3f4/pkgs/applications/editors/jetbrains/ides/mps.nix#L14-L42

I think I prefer the Obsidian way.
