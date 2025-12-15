From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Mon, 15 Dec 2025 00:47:59 +0000
Message-ID: <470797.rc2617651617@nixpkgs.nixlore.dev>
In-Reply-To: <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r2617651617
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
>      in
>      [
>        # Audio method falls back from left to right.
> -      "--with-default-audio-method=\"libao,pipewire,pulse,alsa,oss\""
> +      "--with-default-audio-method=\"libao,pipewire,pulse,alsa,oss,nas\""

We do not support `nas`. It looks like some kind of ancient relic, only used by `gbsplay` in Nixpkgs. I would rather make this expression simpler than introduce more random niche features without a good use case.
