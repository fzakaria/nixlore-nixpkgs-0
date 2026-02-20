From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: add darwin support
Date: Fri, 20 Feb 2026 20:53:16 +0000
Message-ID: <491588.rc2835058768@nixpkgs.nixlore.dev>
In-Reply-To: <491588.patch.9840a2b3aba3@nixpkgs.nixlore.dev>
References: <491588@nixpkgs.nixlore.dev> <491588.patch.9840a2b3aba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491588#discussion_r2835058768
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
> @@ -49,21 +68,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    buildInputs = [
>      glib
> -    alsa-lib
>      pulseaudio
> +  ]
> +  ++ lib.optionals stdenv.isDarwin [
> +    llvmPackages.clang

Are you sure we need clang in build inputs? Why would webrtc need to link to the compiler?
