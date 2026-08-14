From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifont: fix cross compilation
Date: Fri, 14 Aug 2026 20:02:46 +0000
Message-ID: <552574.rc3786808670@nixpkgs.nixlore.dev>
In-Reply-To: <552574.patch.254d04d4bc80@nixpkgs.nixlore.dev>
References: <552574@nixpkgs.nixlore.dev> <552574.patch.254d04d4bc80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552574#discussion_r3786808670
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unifont/package.nix b/pkgs/by-name/un/unifont/package.nix
> @@ -25,6 +27,14 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      rm -r font/precompiled
>      patchShebangs ./src
> +    ${lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

nit: string concatenation would look better here than interpolation
