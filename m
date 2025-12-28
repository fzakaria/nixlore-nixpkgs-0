From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.131.0 -> 1.138.0
Date: Sun, 28 Dec 2025 03:07:47 +0000
Message-ID: <463915.rc2649445441@nixpkgs.nixlore.dev>
In-Reply-To: <463915.rc2649134079@nixpkgs.nixlore.dev>
References: <463915@nixpkgs.nixlore.dev> <463915.rc2649134079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463915#discussion_r2649445441
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
> @@ -9,8 +9,16 @@
> [...]
> +  boost,
> +  mimalloc,
>    gitUpdater,
>    callPackage,
> +  versionCheckHook,
> +
> +  # sv-lang (slang) build is broken on darwin
> +  enable_slang_frontend ? stdenv.hostPlatform.isLinux,

Thanks for the review!
Fixed.
