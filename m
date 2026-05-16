From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esh: 0.1.1 -> 0.3.2
Date: Sat, 16 May 2026 20:08:26 +0000
Message-ID: <516334.rc3253392804@nixpkgs.nixlore.dev>
In-Reply-To: <516334.patch.c93d5e8a49d1@nixpkgs.nixlore.dev>
References: <516334@nixpkgs.nixlore.dev> <516334.patch.c93d5e8a49d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516334#discussion_r3253392804
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esh/package.nix b/pkgs/by-name/es/esh/package.nix
> @@ -34,13 +34,26 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    postPatch = ''
> -    patchShebangs .
> +    patchShebangs esh
> +    patchShebangs tests/*.t
> +    patchShebangs tests/run-tests
> +    patchShebangs tests/diff-test

Is there a reason on why to keep this? This doesn't seem to be required and should already be done by `stdenv`. Removing it produces a one to one identical source.
