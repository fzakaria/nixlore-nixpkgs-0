From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lsp-format-modifications-nvim: init at 2025-12-11
Date: Thu, 11 Dec 2025 06:49:23 +0000
Message-ID: <469822.rc2609387426@nixpkgs.nixlore.dev>
In-Reply-To: <469822@nixpkgs.nixlore.dev>
References: <469822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469822#discussion_r2609387426
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyroveil/package.nix b/pkgs/by-name/py/pyroveil/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  init = ./init.sh;
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/pyroveil"
> +    cp -r ../hacks "$out/share/pyroveil"
> +    install -D "$init" "$out/bin/pyroveil-init"

```suggestion
    install -D '${./init.sh}' "$out/bin/pyroveil-init"
```
