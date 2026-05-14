From: "dodomorandi" <dodomorandi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix php-gd function detection in cross-compilation
Date: Thu, 14 May 2026 16:05:23 +0000
Message-ID: <516877.rc3242647490@nixpkgs.nixlore.dev>
In-Reply-To: <516877.rc3242273717@nixpkgs.nixlore.dev>
References: <516877@nixpkgs.nixlore.dev> <516877.rc3242273717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516877#discussion_r3242647490
X-GitHub-Login: dodomorandi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -486,11 +491,54 @@ lib.makeScope pkgs.newScope (
> [...]
> +                  gdImageVariables = defaultGdImageVariables ++ (builtins.concatLists gdImageVariablesLists);
> +                in
> +                [
> +                  "--enable-gd"
> +                  "--with-external-gd=${gd.dev}"
> +                  "--enable-gd-jis-conv"
> +                ]
> +                ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) gdImageVariables;

Oh, thank you for the suggestion. I did not know about that and I also saw this pattern elsewhere.
