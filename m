From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jwt_tool: init at 2.3.0
Date: Wed, 25 Mar 2026 01:51:53 +0000
Message-ID: <502043.rc2985270935@nixpkgs.nixlore.dev>
In-Reply-To: <502043.patch.500d95ecc298@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev> <502043.patch.500d95ecc298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043#discussion_r2985270935
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwt_tool/package.nix b/pkgs/by-name/jw/jwt_tool/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pycryptodomex
> +    requests
> +    ratelimit
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D jwt_tool.py "$out"/bin/${finalAttrs.meta.mainProgram}

this is not a good practice

> [Meta-attributes](https://nixos.org/manual/nixpkgs/stable/#chap-meta) are not passed to the builder of the package. Thus, a change to a meta-attribute doesn’t trigger a recompilation of the package

```suggestion
    install -D jwt_tool.py "$out"/bin/jwt_tool
```
