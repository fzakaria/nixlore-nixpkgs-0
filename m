From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fixed darwin build failure
Date: Thu, 15 Oct 2026 08:27:30 +0000
Message-ID: <574333.rc4280729553@nixpkgs.nixlore.dev>
In-Reply-To: <574333.patch.d6204e5957db@nixpkgs.nixlore.dev>
References: <574333@nixpkgs.nixlore.dev> <574333.patch.d6204e5957db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574333#discussion_r4280729553
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -72,6 +72,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      # PermissionDenied (Operation not permitted)
>      "--skip=change_password"
>      "--skip=multi_user_test"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Times out waiting for captured output on Darwin.

Do we know why the test fails? Is it related to the Nix sandbox or build environment? If not, is there an upstream issue for this?

IMHO we shouldn't disable a failing test if we don't understand why it fails. It may result in broken functionality.
