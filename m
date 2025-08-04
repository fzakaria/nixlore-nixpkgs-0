From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"haskell.compiler.ghc981:_build_stage_2_?= =?utf-8?q?compiler_for_=E2=80=9Cnative_c=E2=80=A6?=
Date: Mon, 04 Aug 2025 17:10:17 +0000
Message-ID: <430983.rc2252110901@nixpkgs.nixlore.dev>
In-Reply-To: <430983.patch.e41ac2f2a670@nixpkgs.nixlore.dev>
References: <430983@nixpkgs.nixlore.dev> <430983.patch.e41ac2f2a670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430983#discussion_r2252110901
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -132,10 +132,12 @@
> [...]
> +      # N. B. hadrian ignores this setting if it doesn't agree it's possible,
> +      # i.e. when its cross-compiling setting is true. So while we could, in theory,
> +      # build Stage2 if hostPlatform.canExecute targetPlatform, hadrian won't play
> +      # ball (with make, Stage2 was built if hostPlatform.system == targetPlatform.system).
> +      if stdenv.hostPlatform == stdenv.targetPlatform then
> +        "Stage2" # native compiler
>        else
>          "Stage1" # cross compiler

If we end up with Stage 1 only, even when setting Stage 2... do we actually need to set this at all?

This seems like the only reason we use a default value for `hadrianUserSettings` - to be able to set `finalStage`. What if we just default it to `null` and not set a custom config if it's not provided explicitly? Using the defaults should just work then, I guess.
