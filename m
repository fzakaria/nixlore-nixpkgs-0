From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openzl: init at 0.1.0
Date: Thu, 09 Oct 2025 05:30:19 +0000
Message-ID: <450160.rc2415609980@nixpkgs.nixlore.dev>
In-Reply-To: <450160.patch.256234f33a2b@nixpkgs.nixlore.dev>
References: <450160@nixpkgs.nixlore.dev> <450160.patch.256234f33a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450160#discussion_r2415609980
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openzl/package.nix b/pkgs/by-name/op/openzl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  postInstall =
> +    if enableTools then
> +      ''
> +        mkdir -p $out/bin
> +        cp cli/zli* $out/bin/zli
> +        cp tools/sddl/sddl_compiler* $out/bin/sddl_compiler

```suggestion
        install -D cli/zli* $out/bin/zli
        install -D tools/sddl/sddl_compiler* $out/bin/sddl_compiler
```
