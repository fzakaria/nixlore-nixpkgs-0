From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Wed, 11 Feb 2026 16:16:57 +0000
Message-ID: <432957.rc2794184471@nixpkgs.nixlore.dev>
In-Reply-To: <432957.patch.1b0981b3cbf6@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.patch.1b0981b3cbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2794184471
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -15,113 +15,155 @@ let
> [...]
> -      }
> -    )
> -    ''
> -      ${buildPackages.perl}/bin/perl -w ${builder}
> -      eval "$postBuild"
> -    ''
> +        ++ lib.optional (lib.stringLength finalAttrs.pkgs >= 128 * 1024) "pkgs"
> +        ++ derivationArgs.passAsFile or [ ];

I will note that `passAsFile` is not very compatible with `structuredAttrs`, so the the goal is to move `buildEnv` to `structuredAttrs`, this should probably be removed.

1. When `__structuredAttrs = false`, one can find values via `$myAttrPath` set in the environment, while `$myAttr` is unset
2. When `__structuredAttrs = true`, `$myAttrPath` is unset, and `myAttr` contains the value that would be in the file

So I would not recommend exposing that to users.
