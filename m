From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 19:39:41 +0000
Message-ID: <563175.rc4097708119@nixpkgs.nixlore.dev>
In-Reply-To: <563175.r5309276267@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.r5309276267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4097708119
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix b/pkgs/applications/editors/emacs/build-support/wrapper-test/default.nix
> @@ -14,21 +16,41 @@ let
> [...]
> +    (mkEpkg "default" ./default.el epkgs.melpaBuild)
> +    cowsay
> +    (epkgs.treesit-grammars.with-grammars (ps: [ ps.tree-sitter-nix ]))
> +  ]);
> +
> +  runTest = writeShellApplication {
> +    name = "run-emacs-wrapper-test";
> +    runtimeInputs = [ emacsWithPackages ];

```suggestion
    runtimeInputs = [ emacsWithPackages ];
    runtimeEnv = {
      # emulate a default NixOS env where INFOPATH is set like this (not ending with a ":")
      INFOPATH = "/fake-info-dir1:/fake-info-dir2";
      EMACS_TEST_VERBOSE = 1; # make ERT output verbose
    };
```

It makes more sense to move these env vars here so that this script contains _all_ test logic except display server.
