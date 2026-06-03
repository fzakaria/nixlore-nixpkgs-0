From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ironcalc: init at 0.7.1-unstable-2026-04-29
Date: Wed, 03 Jun 2026 07:24:18 +0000
Message-ID: <500348.rc3346656044@nixpkgs.nixlore.dev>
In-Reply-To: <500348.patch.66764d57c09a@nixpkgs.nixlore.dev>
References: <500348@nixpkgs.nixlore.dev> <500348.patch.66764d57c09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500348#discussion_r3346656044
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironcalc/package.nix b/pkgs/by-name/ir/ironcalc/package.nix
> @@ -0,0 +1,197 @@
> [...]
> +    ];
> +
> +    doCheck = true;
> +
> +    # for aarch64-darwin and aarch64-linux
> +    # there are a lot of undefined references to Py
> +    # https://github.com/PyO3/pyo3/issues/1800
> +    checkNoDefaultFeatures = lib.optional stdenv.hostPlatform.isAarch64 true;

Not sure here, but `checkNoDefaultFeatures` expects boolean. 

```suggestion
    checkNoDefaultFeatures = stdenv.hostPlatform.isAarch64;
```
