From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunster: 0.9.0 -> 0.14.0
Date: Tue, 28 Oct 2025 13:11:47 +0000
Message-ID: <445285.rc2469523548@nixpkgs.nixlore.dev>
In-Reply-To: <445285.patch.bd1ab0da757b@nixpkgs.nixlore.dev>
References: <445285@nixpkgs.nixlore.dev> <445285.patch.bd1ab0da757b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445285#discussion_r2469523548
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bunster/package.nix b/pkgs/by-name/bu/bunster/package.nix
> @@ -4,34 +4,43 @@
> [...]
> +    # - standard unix path
> +    # - plataform specific errors (e.g fflush)
> +    go test -skip='TestBunster/tests/(conditionals|builtins|01)'
> +    runHook postCheck
> +  '';
>  
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;

This works for me.

```suggestion

  nativeCheckInputs = [ util-linux ];
  checkFlags = [ "-skip=TestBunster/tests/(conditionals|builtins|01)" ];

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
```
