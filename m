From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash-mpd-cli: enable sandbox feature on Linux
Date: Sat, 27 Dec 2025 20:55:20 +0000
Message-ID: <474608.rc2649321369@nixpkgs.nixlore.dev>
In-Reply-To: <474608.patch.d198c904b973@nixpkgs.nixlore.dev>
References: <474608@nixpkgs.nixlore.dev> <474608.patch.d198c904b973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474608#discussion_r2649321369
X-GitHub-Login: gaelj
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

Make the new sandboxing feature available:

```
cargoBuildFlags = lib.optional stdenv.hostPlatform.isLinux "--features=sandbox";
```

I tested and it accepts the new CLI flag, as well as showing it in --help:

```
--sandbox
    Enable experimental security sandboxing for our code and helper applications.
```
