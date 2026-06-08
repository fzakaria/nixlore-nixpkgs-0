From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libsoup_2_4: drop
Date: Mon, 08 Jun 2026 14:24:07 +0000
Message-ID: <529295.rc3373959034@nixpkgs.nixlore.dev>
In-Reply-To: <529295.rc3371447195@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev> <529295.rc3371447195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295#discussion_r3373959034
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3001,6 +3001,10 @@ with haskellLib;
>      revision = null;
>      editedCabalFile = null;
>    } (warnAfterVersion "0.3.0.0" super.botan-bindings);
> +
> +  # 2026-05-31: Require libsoup 2.4, which has been dropped from Nixpkgs.
> +  gi-soup2 = markBroken super.gi-soup2;
> +  spike = markBroken super.spike;

You probably want to omit `--fast`, because at least `gi-soup2` will have reverse dependencies, which should be marked transitively broken.

Unfortunately, we can't always keep this file up to date, some PRs are merged without running the script, so these things come up over time. If you want a truly clean commit, you could run the script separately before, committing the changes as just something like `haskellPackages: regenerate hackage packages` or so and the running it again on the commit marking these two packages as broken. This will update the file entirely, but will also allow us to see what your change will do to transitive deps.
