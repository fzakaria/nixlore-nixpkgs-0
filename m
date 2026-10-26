From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcraft: init at 0.14.0
Date: Mon, 26 Oct 2026 11:41:37 +0000
Message-ID: <571437.rc4376809705@nixpkgs.nixlore.dev>
In-Reply-To: <571437.patch.baac8935f222@nixpkgs.nixlore.dev>
References: <571437@nixpkgs.nixlore.dev> <571437.patch.baac8935f222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571437#discussion_r4376809705
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfcraft/package.nix b/pkgs/by-name/pd/pdfcraft/package.nix
> @@ -50,23 +50,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -  # The `lightcraft` crate runs live GPU tests; software rendering in CI is too slow.
> +  # The `pdfcraft` crate runs live GPU tests; software rendering in CI is too slow.
>    cargoTestFlags = [
> -    "--package=lightcraft-cli"
> +    "--package=pdfcraft-cli"
>    ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.isx86_64 ''

please move postPatch after src section
