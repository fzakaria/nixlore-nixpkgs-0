From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Tue, 14 Oct 2025 02:14:09 +0000
Message-ID: <442722.rc2427738395@nixpkgs.nixlore.dev>
In-Reply-To: <442722.rc2426262627@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev> <442722.rc2426262627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#discussion_r2427738395
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1025,6 +1027,95 @@ optionalAttrs allowAliases aliases
> [...]
> +            in
> +            {
> +              inherit rawVim vimOr;
> +            }
> +            // mapAttrs (_name: type: vimOr type) types;
> +        };
> +
> +      generate = name: value: pkgs.writeText name (toVim value);

I'm not aware of anything like this for Vim script, would be nice though for Vim plugin development too!

Considering how Vimscript does certain things though, like back-slash on following line to ignore previous new-line character and pipes being like other languages' semi-colon...

```vim
let b:varName = {
    \   'key': 'value'
    \ }

function foo() | echo 'bar' | endfunction
```

...  And that ain't touching on `fun` and `function`, and other abbreviations being valid, so I don't envy anyone trying to implement static analysis for it.

When I get 'round to adding doc-comments I'll probably add something like, "use at own risk", for `mkRaw` because it really is risky
