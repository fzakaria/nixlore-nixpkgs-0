From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: fix darwin builds and unbreak (4/4)
Date: Mon, 02 Nov 2026 06:33:29 +0000
Message-ID: <581958.rc4439514339@nixpkgs.nixlore.dev>
In-Reply-To: <581958.patch.e8009eb98451@nixpkgs.nixlore.dev>
References: <581958@nixpkgs.nixlore.dev> <581958.patch.e8009eb98451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581958#discussion_r4439514339
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pomodoro/package.nix b/pkgs/by-name/po/pomodoro/package.nix
> @@ -16,15 +16,18 @@ rustPlatform.buildRustPackage {
>      sha256 = "sha256-ZA1q1YVJcdSUF9NTikyT3vrRnqbsu5plzRI2gMu+qnQ=";
>    };
>  
> +  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''

Would be nice to explain why this is needed on Darwin.
