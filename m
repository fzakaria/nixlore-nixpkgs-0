From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code-bin: init at 0.0.12
Date: Mon, 15 Sep 2025 12:44:50 +0000
Message-ID: <442843.rc2348883017@nixpkgs.nixlore.dev>
In-Reply-To: <442843.rc2348585610@nixpkgs.nixlore.dev>
References: <442843@nixpkgs.nixlore.dev> <442843.rc2348585610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442843#discussion_r2348883017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code-bin/package.nix b/pkgs/by-name/qw/qwen-code-bin/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    nodejs
> +    makeWrapper
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D "$src" "$out/bin/qwen"

cwd/pwd as current/print working directory or more easily we should install it from a relative path

I would expect maybe something like:

```suggestion
    install -D "qwen" "$out/bin/qwen"
```
