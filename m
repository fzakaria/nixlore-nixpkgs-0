From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.131.0 -> 1.138.0
Date: Sat, 27 Dec 2025 13:15:54 +0000
Message-ID: <463915.rc2649134079@nixpkgs.nixlore.dev>
In-Reply-To: <463915.patch.2f56d23d2a05@nixpkgs.nixlore.dev>
References: <463915@nixpkgs.nixlore.dev> <463915.patch.2f56d23d2a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463915#discussion_r2649134079
X-GitHub-Login: SigmaSquadron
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

This should use `camelCase` per the [Syntax Guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax).
