From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyauth: init at 5.0.1
Date: Sat, 21 Feb 2026 12:06:18 +0000
Message-ID: <476356.rc2836128238@nixpkgs.nixlore.dev>
In-Reply-To: <476356.patch.82f035f07779@nixpkgs.nixlore.dev>
References: <476356@nixpkgs.nixlore.dev> <476356.patch.82f035f07779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476356#discussion_r2836128238
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyauth/package.nix b/pkgs/by-name/ti/tinyauth/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    ];
> +
> +    configurePhase = ''
> +      runHook preConfigure
> +
> +      bun install --no-progress --frozen-lockfile
> +      substituteInPlace node_modules/.bin/{tsc,vite} \
> +        --replace-fail "/usr/bin/env node" "${lib.getExe nodejs-slim_latest}"

```suggestion
        --replace-fail "/usr/bin/env node" "${lib.getExe bun}"
```

Any reason you don't just use bun here? Seems to work fine, but note that the `outputHash` changes.
