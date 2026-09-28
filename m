From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Mon, 28 Sep 2026 14:06:35 +0000
Message-ID: <470797.rc4123094140@nixpkgs.nixlore.dev>
In-Reply-To: <470797.rc3606524446@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.rc3606524446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r4123094140
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -103,37 +114,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  configureFlags =
> +    let
> +      inherit (lib) withFeature;
> +    in
> +    [
> +      "--sysconfdir=/etc"
> +      # Audio method falls back from left to right.
> +      "--with-default-audio-method=\"libao,pulse,pipewire,alsa,oss\""

Speechd will skip unsupported methods, hence the comment above.
