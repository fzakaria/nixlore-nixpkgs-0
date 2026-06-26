From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlkit: also install barry
Date: Fri, 26 Jun 2026 16:08:58 +0000
Message-ID: <528275.rc3482652729@nixpkgs.nixlore.dev>
In-Reply-To: <528275.rc3482570153@nixpkgs.nixlore.dev>
References: <528275@nixpkgs.nixlore.dev> <528275.rc3482570153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528275#discussion_r3482652729
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlkit/package.nix b/pkgs/by-name/ml/mlkit/package.nix
> @@ -54,7 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      license = lib.licenses.gpl2Plus;
> -    platforms = lib.platforms.unix;
> +    platforms = [
> +      "aarch64-darwin"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "x86_64-linux"
> +    ];

This is reasonable. Also, while one may be able to get MLKit itself to run on ARM (by compiling it with MLton), the MLKit compiler *itself* can only generate x86-64 code, so there is little point in doing so.
