From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ab-av1: Fix ffmpeg missing from PATH, add maintainer
Date: Fri, 28 Aug 2026 00:00:48 +0000
Message-ID: <553581.rc3876780982@nixpkgs.nixlore.dev>
In-Reply-To: <553581.patch.174257bf708a@nixpkgs.nixlore.dev>
References: <553581@nixpkgs.nixlore.dev> <553581.patch.174257bf708a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553581#discussion_r3876780982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/ab-av1/package.nix b/pkgs/by-name/ab/ab-av1/package.nix
> @@ -19,9 +21,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    makeWrapper
> +  ];
>  
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    wrapProgram $out/bin/ab-av1 \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          (ffmpeg.override {

Can we use ffmpeg-headless?
