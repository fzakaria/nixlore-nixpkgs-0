From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper-estimator: Fix missing `libgit2` dependencies
Date: Fri, 13 Nov 2026 13:54:29 +0000
Message-ID: <587557.rc4564134217@nixpkgs.nixlore.dev>
In-Reply-To: <587557.patch.2fee14ed2005@nixpkgs.nixlore.dev>
References: <587557@nixpkgs.nixlore.dev> <587557.patch.2fee14ed2005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587557#discussion_r4564134217
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klipper-estimator/package.nix b/pkgs/by-name/kl/klipper-estimator/package.nix
> @@ -19,15 +18,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    env.TOOL_VERSION = "v${finalAttrs.version}";
>  
>    buildInputs = [
>      openssl
> -  ]
> -  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -    libgit2
> +    libgit2.dev

Is the `.dev` really necessairy? If it is, lib.getDev might be more robust.
