From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Mon, 14 Sep 2026 00:21:17 +0000
Message-ID: <544993.rc4001413172@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3989154547@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3989154547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4001413172
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  # Same repository (and release hashes) as rocq-core
> +  # release = { version = "rocq-core src hash for that version"; };
> +  release = {
> +    "${version'}".sha256 = (rocq-core'.src.hash);
> +  };
> +  releaseRev = v: "V${v}";
> +  # NOTE: directly reusing `rocq-core.src` falls into the `case = isString` of
> +  # the mkRocqDerivation fetcher, causing to set the package version as "dev"

As expected, when trying to generate nix actions for `coq-nix-toolbox` for `master`:
```console
$ nix-shell --arg do-nothing true --run "genNixActions"
...
generating XXXXX/repos/coq-nix-toolbox/.github/workflows/nix-action-master.yml
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while evaluating strict
         at «internal»:1:552:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: unable to download 'https://github.com/coq/coq/archive/dev.tar.gz': HTTP error 404 ()

       response body:

       404: Not Found

       note: trace involved the following derivations:
       derivation 'rocqdev-coq-shell-dev'
       derivation 'jsonAction'
```
It attempts to download from `archive/dev.tar.gz` instead of <https://github.com/coq/coq/archive/master.tar.gz>.

It seems that my code wrongly handles the `dev` version and the `rev` argument for the `mkRocqDerivation` fetch is wrongly set to `dev` for `rocqide` and `rocqide-server`.

<https://github.com/NixOS/nixpkgs/blob/5148f6957fbb8cb6da56ac95d32a93e8128f2d35/pkgs/build-support/rocq/meta-fetch/default.nix#L86>

I am unsure if this is truly of importance since all other CI for 9.0-3 all succeed in <https://github.com/rocq-community/coq-nix-toolbox/pull/497>. (only some CI jobs fail because github appeared to be down for some git clones...)
