From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: add darwin support
Date: Sat, 21 Feb 2026 02:33:27 +0000
Message-ID: <491588.rc2835719179@nixpkgs.nixlore.dev>
In-Reply-To: <491588.rc2835058768@nixpkgs.nixlore.dev>
References: <491588@nixpkgs.nixlore.dev> <491588.rc2835058768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491588#discussion_r2835719179
X-GitHub-Login: iamanaws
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

Good catch. We don't need it anymore, it was part of a previous patch that was using it for substitution
