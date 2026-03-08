From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fix a few packages with high reverse dependencies
Date: Sun, 08 Mar 2026 17:05:31 +0000
Message-ID: <497811.rc2902128799@nixpkgs.nixlore.dev>
In-Reply-To: <497811.rc2901663285@nixpkgs.nixlore.dev>
References: <497811@nixpkgs.nixlore.dev> <497811.rc2901663285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497811#discussion_r2902128799
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2492,6 +2492,12 @@ with haskellLib;
> [...]
>    # Unmaintained
>    records-sop = doJailbreak super.records-sop;
> +  failure = appendPatch (fetchpatch {
> +    # https://github.com/snoyberg/failure/pull/5
> +    name = "switch-error-to-except";
> +    url = "https://github.com/snoyberg/failure/commit/d46bebb5afdc17a0feb268bc86adb00b7edc4cc3.patch";
> +    sha256 = "sha256-CDd/vvlRq1cldyH+qsJVNMiwViqKVSosr9A0ilv2gLM";
> +  }) (doJailbreak super.failure);

```
$ nix-build -E 'with (import ./. { }).haskell.packages.ghc94; [ accelerate failure util ]'
/nix/store/5fbskjcj187930h5yxr1rm8dzpm2nz6a-accelerate-1.3.0.0-unstable-2026-01-30
/nix/store/c5055100kh2indws9q5y8wwlzm872448-failure-0.2.0.3
/nix/store/98kfa73vy2rf7ld1nfl2bspjfkl865zz-util-0.1.17.1
```
```
$ nix-build -E 'with (import ./. { }).haskell.packages.ghc910; [ accelerate failure util ]'
/nix/store/ixr7zaalssjszjcm5xjk92y64w9sknwx-accelerate-1.3.0.0-unstable-2026-01-30
/nix/store/rmxvripccxy5lb4zmcacji1jm0vgc506-failure-0.2.0.3
/nix/store/i8hdj6r6wq3irsvw9mlgjld5wmc7z98w-util-0.1.17.1
```

```
# with cryptonite dontCheck
$ nix-build -E 'with (import ./. { }).haskell.packages.ghc912; [ accelerate failure util ]'
/nix/store/ph76cb4nq1wx03zzhainphyh7ncn615v-accelerate-1.3.0.0-unstable-2026-01-30
/nix/store/y1zll5xihv897q2n8fpk09y3br6i8jpf-failure-0.2.0.3
/nix/store/0dmlk7xxv84bx12ykl4y63mkyw0f2qwn-util-0.1.17.1
```
