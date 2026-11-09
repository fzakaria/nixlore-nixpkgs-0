From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eilmeldung: use system aws-lc and sqlite
Date: Mon, 09 Nov 2026 15:48:48 +0000
Message-ID: <585485.rc4514724364@nixpkgs.nixlore.dev>
In-Reply-To: <585485.rc4513935364@nixpkgs.nixlore.dev>
References: <585485@nixpkgs.nixlore.dev> <585485.rc4513935364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585485#discussion_r4514724364
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
> @@ -21,7 +24,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  buildInputs = [
> +    aws-lc
> +    sqlite
> +  ];
> +
>    nativeBuildInputs = [
> +    pkg-config
>      rustPlatform.bindgenHook

Better to be explicit than rely upon propagated deps. Both of the added deps ostensibly require it, though due to some linker flag shenanigangs you can make sqlite work without it. But I highly recommend always using pkg-config as that can break.
