From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Mon, 23 Mar 2026 17:21:58 +0000
Message-ID: <432957.rc2976453235@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2794184471@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2794184471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2976453235
X-GitHub-Login: philiptaron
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

That's a good idea. I'll do that prior to merge.
