From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyro-ppl: 1.9.1 -> 1.9.2
Date: Tue, 06 Oct 2026 13:04:18 +0000
Message-ID: <570459.rc4195598742@nixpkgs.nixlore.dev>
In-Reply-To: <570459.patch.fa04572db54e@nixpkgs.nixlore.dev>
References: <570459@nixpkgs.nixlore.dev> <570459.patch.fa04572db54e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570459#discussion_r4195598742
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
> @@ -55,29 +59,54 @@ buildPythonPackage rec {
> [...]
>      "pyro.infer"
>      "pyro.optim"
>    ];
>  
> +  # Added for the tests/distributions/test_spanning_tree.py
> +  preCheck = ''
> +    export TORCH_EXTENSIONS_DIR="$TMPDIR/torch-extensions"
> +    mkdir -p "$TORCH_EXTENSIONS_DIR"

would this work?

```suggestion
    export TORCH_EXTENSIONS_DIR=$(mktemp -d)
```
