From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix darwin builds and unbreak (4/4)
Date: Wed, 04 Nov 2026 09:15:12 +0000
Message-ID: <581958.rc4465762103@nixpkgs.nixlore.dev>
In-Reply-To: <581958.patch.e8009eb98451@nixpkgs.nixlore.dev>
References: <581958@nixpkgs.nixlore.dev> <581958.patch.e8009eb98451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581958#discussion_r4465762103
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomodoro/package.nix b/pkgs/by-name/po/pomodoro/package.nix
> @@ -16,15 +16,20 @@ rustPlatform.buildRustPackage {
>      sha256 = "sha256-ZA1q1YVJcdSUF9NTikyT3vrRnqbsu5plzRI2gMu+qnQ=";
>    };
>  
> +  # the Darwin sandbox forbids writing to ~/.cache/clang, so we override CLANG_MODULE_CACHE_PATH

It'd be nice to not add to many lines between the `src.hash` and the `cargoHash` - they usually change together in version bumps, and if by chance somebody in the future updates only `src.hash` and forgets to update `cargoHash`, a reviewer will not notice this mistake because they won't see any `cargoHash` in the diff hunk. Also, this small reduction in future diff hunks helps a bit to not bloat nixpkgs.
