From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Mon, 23 Mar 2026 15:39:28 +0000
Message-ID: <432957.rc2975862409@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2794184471@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2794184471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2975862409
X-GitHub-Login: SFrijters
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

Would it be possible to explicitly set `__structuredAttrs = false;` inside this derivation? It would make it easier to test things with `structuredAttrsByDefault = true;` and `__structuredAttrs = false;` is an easily greppable marker to see that something still needs to be done here (its use in nixpkgs is currently very rare - as it should be).

`symlinkJoin` has similar issues after migration to `extendMkDerivation` and I currently have an open PR https://github.com/NixOS/nixpkgs/pull/498935 that sets it for that one as well (and you can still veto that change as well if you want).
