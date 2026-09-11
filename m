From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 11 Sep 2026 12:46:15 +0000
Message-ID: <560431.rc3989238840@nixpkgs.nixlore.dev>
In-Reply-To: <560431.patch.6f5d02d92082@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.patch.6f5d02d92082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r3989238840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
> @@ -38,79 +42,83 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
>    postPatch = ''
> -    grep -q 'inputtino#${inputtino-src.rev}' Cargo.lock || {
> -      echo "ERROR: inputtino revision needs update (must match Cargo.lock)"
> -      exit 1
> -    }
> +    # Keep the separately fetched C++ tree in lock-step with the git crate.
> +    grep -Fq "inputtino#${inputtino-src.rev}" Cargo.lock

We want to keep the message here as otherwise the build just fails out of nowhere
