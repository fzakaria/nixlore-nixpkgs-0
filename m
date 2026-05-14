From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix php-gd function detection in cross-compilation
Date: Thu, 14 May 2026 15:05:33 +0000
Message-ID: <516877.rc3242273717@nixpkgs.nixlore.dev>
In-Reply-To: <516877.patch.a0c3d4cd74ac@nixpkgs.nixlore.dev>
References: <516877@nixpkgs.nixlore.dev> <516877.patch.a0c3d4cd74ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516877#discussion_r3242273717
X-GitHub-Login: Ma27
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

The preferred way of checking is `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
