From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Thu, 19 Mar 2026 20:46:15 +0000
Message-ID: <432957.rc2962617061@nixpkgs.nixlore.dev>
In-Reply-To: <432957.rc2794184471@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.rc2794184471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2962617061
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

Good call. I pushed a test in 61eaaf618422 that confirms the situation is actually worse than just `passAsFile`. `builder.pl` reads everything from %ENV, so the **entire builder** is incompatible with `__structuredAttrs`. Passing `derivationArgs.__structuredAttrs = true` causes `builder.pl` to die immediately because `$ENV{"pathsToLinkJSON"}` is empty (the value is obviously in the JSON attrs file instead).

The test uses `testers.testBuildFailure'` to assert that this fails with exit code 255 and the expected error message, so it's documented as a known limitation.

My ambition is to make every buildEnv call use `__structuredAttrs`, but that'll take a different PR to implement, as this one is ambitious enough on its own. `builder.pl` would need to learn to read from `$NIX_ATTRS_JSON_FILE` when available. For this PR, I think we're fine leaving `passAsFile` as-is since it's only an issue once structuredAttrs is actually enabled.
