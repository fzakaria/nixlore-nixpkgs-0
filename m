From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix building with gcc > 13
Date: Wed, 11 Feb 2026 17:20:56 +0000
Message-ID: <489125.rc2794525330@nixpkgs.nixlore.dev>
In-Reply-To: <489125.patch.6983c2ea73d9@nixpkgs.nixlore.dev>
References: <489125@nixpkgs.nixlore.dev> <489125.patch.6983c2ea73d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489125#discussion_r2794525330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ua/uasm/package.nix b/pkgs/by-name/ua/uasm/package.nix
> @@ -1,57 +1,54 @@
> [...]
> +  env.CFLAGS = "-std=c99 -Wno-incompatible-pointer-types -Wno-implicit-function-declaration -Wno-int-conversion";
> +
>    installPhase = ''
>      runHook preInstall
>  
>      install -Dt "$out/bin" -m0755 GccUnixR/uasm
> -    install -Dt "$out/share/doc/${pname}" -m0644 {Readme,History}.txt Doc/*
> +    install -Dt "$out/share/doc/${finalAttrs.pname}" -m0644 {Readme,History}.txt Doc/*

```suggestion
    install -Dt "$out/share/doc/uasm" -m0644 {Readme,History}.txt Doc/*
```
