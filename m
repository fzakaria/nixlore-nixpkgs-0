From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fixed darwin build failure
Date: Thu, 15 Oct 2026 10:10:03 +0000
Message-ID: <574333.rc4281685520@nixpkgs.nixlore.dev>
In-Reply-To: <574333.rc4280729553@nixpkgs.nixlore.dev>
References: <574333@nixpkgs.nixlore.dev> <574333.rc4280729553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574333#discussion_r4281685520
X-GitHub-Login: mulatta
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

Hi, I've found actual root cause, and it is related with the test finding `/etc/bashrc`. 
Can i make a PR for this? Anyone preparing for this?
