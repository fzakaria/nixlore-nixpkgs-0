From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jwt_tool: init at 2.3.0
Date: Mon, 23 Mar 2026 19:36:36 +0000
Message-ID: <502043.rc2977164254@nixpkgs.nixlore.dev>
In-Reply-To: <502043.patch.500d95ecc298@nixpkgs.nixlore.dev>
References: <502043@nixpkgs.nixlore.dev> <502043.patch.500d95ecc298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502043#discussion_r2977164254
X-GitHub-Login: yzhou216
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
> +    install -D jwt_tool.py $out/bin/jwt_tool

```suggestion
    install -D jwt_tool.py "$out"/bin/${finalAttrs.meta.mainProgram}
```
