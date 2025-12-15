From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Mon, 15 Dec 2025 00:41:55 +0000
Message-ID: <470797.rc2617644673@nixpkgs.nixlore.dev>
In-Reply-To: <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r2617644673
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -101,10 +115,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    configureFlags = [
>      # Audio method falls back from left to right.
> -    "--with-default-audio-method=\"libao,pulse,alsa,oss\""
> +    "--with-default-audio-method=\"libao,pipewire,pulse,alsa,oss\""

The pipewire support is only initial according to [0.12 changelog](https://github.com/brailcom/speechd/releases/tag/0.12.0) and there have been [issues reported with it](https://github.com/brailcom/speechd/issues/884#issuecomment-3083838604) so I would only add it after `pulse`.
