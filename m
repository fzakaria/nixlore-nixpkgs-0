From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fixed darwin build failure
Date: Thu, 15 Oct 2026 11:01:03 +0000
Message-ID: <574333.rc4282142202@nixpkgs.nixlore.dev>
In-Reply-To: <574333.rc4280729553@nixpkgs.nixlore.dev>
References: <574333@nixpkgs.nixlore.dev> <574333.rc4280729553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574333#discussion_r4282142202
X-GitHub-Login: SuperSandro2000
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

> IMHO we shouldn't disable a failing test if we don't understand why it fails. It may result in broken functionality.

We do this all the time for random tests that rely to close on the environment where they are executed, as long not to many tests are failing.
