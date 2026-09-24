From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 19:29:34 +0000
Message-ID: <563175.rc4097623392@nixpkgs.nixlore.dev>
In-Reply-To: <563175.r5308965946@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.r5308965946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4097623392
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
> @@ -14,21 +16,41 @@ let
> [...]
> +    }) epkgs.melpaBuild)
> +    (mkEpkg "early-default" ./early-default.el epkgs.melpaBuild)
> +    (mkEpkg "default" ./default.el epkgs.melpaBuild)
> +    cowsay
> +    (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
> +  ]);
> +
> +  runTest = writeShellApplication {

Personally I would apply [this naming convention][1] here:

> New attribute names _should_ be the same as the value in `pname`.

[1]: https://github.com/NixOS/nixpkgs/blob/3b78b0ba2526a452d0382cf6138ad1af127a3500/pkgs/README.md?plain=1#L446 


```suggestion
  run-emacs-wrapper-test = writeShellApplication {
```

Or `run-test = writeShellApplication { name = "run-test"; ... }`
