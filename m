From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"haskell.compiler.ghc981:_build_stage_2_?= =?utf-8?q?compiler_for_=E2=80=9Cnative_c=E2=80=A6?=
Date: Mon, 04 Aug 2025 17:48:41 +0000
Message-ID: <430983.rc2252210293@nixpkgs.nixlore.dev>
In-Reply-To: <430983.rc2252110901@nixpkgs.nixlore.dev>
References: <430983@nixpkgs.nixlore.dev> <430983.rc2252110901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430983#discussion_r2252210293
X-GitHub-Login: sternenseemann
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

That is a good point, `finalStage` is the only setting we can only change via UserSettings and there's not really a situation when we'd actually diverge, shame (though there may be in the future if this gets fixed).

Maybe a change for a future PR.
