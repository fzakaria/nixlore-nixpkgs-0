From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix darwin builds and unbreak (4/4)
Date: Wed, 04 Nov 2026 09:24:28 +0000
Message-ID: <581958.rc4465851047@nixpkgs.nixlore.dev>
In-Reply-To: <581958.rc4465762103@nixpkgs.nixlore.dev>
References: <581958@nixpkgs.nixlore.dev> <581958.rc4465762103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581958#discussion_r4465851047
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomodoro/package.nix b/pkgs/by-name/po/pomodoro/package.nix
> @@ -16,15 +16,20 @@ rustPlatform.buildRustPackage {
>      sha256 = "sha256-ZA1q1YVJcdSUF9NTikyT3vrRnqbsu5plzRI2gMu+qnQ=";
>    };
>  
> +  # the Darwin sandbox forbids writing to ~/.cache/clang, so we override CLANG_MODULE_CACHE_PATH

IIRC the cargo setup/configure hook does verify that the lockfile between the cargo deps and src match, so failing to update the hash should result in a build failure.
