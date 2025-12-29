From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-mpd-cli: enable sandbox feature on Linux
Date: Mon, 29 Dec 2025 22:29:17 +0000
Message-ID: <474608.rc2651878039@nixpkgs.nixlore.dev>
In-Reply-To: <474608.rc2649321369@nixpkgs.nixlore.dev>
References: <474608@nixpkgs.nixlore.dev> <474608.rc2649321369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474608#discussion_r2651878039
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
> @@ -24,16 +24,16 @@ let
> [...]
>      repo = "dash-mpd-cli";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-Q8+HTDdeaqDroBZ1AS+jDxf0yq20jZ+raRCh7gEJYn8=";
> +    hash = "sha256-6MyDKi0M5perS8NmTSKXIkY31876QSH3amUxp9ApshQ=";
>    };
>  
> -  cargoHash = "sha256-YnA/LTw9xCLSnNuFDXlsGzAiTdsst2uIDewuohkkgDU=";
> +  cargoHash = "sha256-aXKSO9fz4111FIiPndmEjqwogF1/NSQ9eZfFCb3rsb0=";

Thanks for the suggestions! I got the sandbox feature to work, though it was a bit tricky: all of the libraries used by the various runtime binaries (e.g., ffmpeg and mp4decrypt) had to be included in the sandbox. [dash-mpd-cli includes `/usr` and `/lib` (as well as any paths specified in `$LD_LIBRARY_PATH`) by default][1], but this doesn't work on Nix. I ended up using `closureInfo` to get the closure for the runtime binaries and filtered the store paths to those which had a `/lib` directory and updated the `makeWrapper` call to set `$LD_LIBRARY_PATH`. I tried some downloads with `--sandbox` and confirmed that they worked.

Edit: Ah... using `readFile` on `closureInfo` here counts as an IFD, so I guess this approach is out.

[1]: https://github.com/emarsden/dash-mpd-rs/blob/7d0ee20f5686a409e1c263c55fdd7832aca0c141/src/sandbox.rs#L44-L51
