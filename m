From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/packages-info: pre-evaluate output paths
Date: Sat, 28 Feb 2026 14:32:30 +0000
Message-ID: <487944.rc2867522231@nixpkgs.nixlore.dev>
In-Reply-To: <487944.patch.5ad5c714395c@nixpkgs.nixlore.dev>
References: <487944@nixpkgs.nixlore.dev> <487944.patch.5ad5c714395c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487944#discussion_r2867522231
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/make-tarball.nix b/pkgs/top-level/make-tarball.nix
> @@ -44,7 +45,12 @@ pkgs.releaseTools.sourceTarball {
>    checkPhase = ''
>      echo "generating packages.json"
>  
> -    NIX_STATE_DIR=$TMPDIR NIX_PATH= nix-instantiate --eval --raw --expr "import $src/pkgs/top-level/packages-info.nix {}" | sed "s|$src/||g" | jq -c > packages.json
> +    echo ' '''${builtins.toJSON supportedSystems}''' ' |

Unsafe escaping/quoting is a bit of a pet peve of mine. Especially when going through multiple "layers" of syntax/evaluation.

Here we could use something like `toVars`, `escapeShellArg`, drv attrs, etc. But it'd be better to avoid the `echo` pipe entirely and instead write an actual JSON file that the nix expression can read.

E.g. using `passAsFile` or using `__structuredAttrs` and its `$NIX_ATTRS_JSON_FILE` file. That way the expression can do something like `fromJSON (readFile $jsonFilePath)`.

Ideally we'd also avoid interpolating shell variables into the expression, using `nix-instantiate --eval --expr '{src, json}: ...' --argstr src "$src" --argstr json "$jsonPath"`. Properly setting variables is much more robust than directly interpolating shell variables into the expression. That's a pre-existing issue though.
