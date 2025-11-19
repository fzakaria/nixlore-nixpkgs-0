From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcamize: init at 2.0.1
Date: Wed, 19 Nov 2025 17:10:55 +0000
Message-ID: <462028.rc2542899092@nixpkgs.nixlore.dev>
In-Reply-To: <462028.patch.77b23f012c44@nixpkgs.nixlore.dev>
References: <462028@nixpkgs.nixlore.dev> <462028.patch.77b23f012c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462028#discussion_r2542899092
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  pkg-config,
> +  ffmpeg,
> +  libgphoto2,
> +  kmod,
> +}:
> +stdenv.mkDerivation rec {

I'd say you could consider `finalAttrs` instead of `rec` but I'm not sure there is an actual doc recommending it.

I was often asked to changed my `rec`s for `finalAttrs`.
- https://github.com/NixOS/nixpkgs/issues/315337
- https://github.com/NixOS/nixpkgs/pull/419020#discussion_r2160384768
