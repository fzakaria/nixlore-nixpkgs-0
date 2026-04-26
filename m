From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hol: k.14 -> 4-trindemossen-2
Date: Sun, 26 Apr 2026 20:23:45 +0000
Message-ID: <509573.rc3144105878@nixpkgs.nixlore.dev>
In-Reply-To: <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
References: <509573@nixpkgs.nixlore.dev> <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509573#discussion_r3144105878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
> @@ -1,47 +1,53 @@
> [...]
> +  # it also fails to build with musl
> +  useMlton =
> +    buildSys != "i686-linux"
> +    && hostSys != "i686-linux"
> +    && !stdenv.buildPlatform.isMusl
> +    && !stdenv.hostPlatform.isMusl
> +    && lib.elem buildSys mlton.meta.platforms
> +    && lib.elem hostSys mlton.meta.platforms;

```suggestion
    stdenv.buildPlatform.system != "i686-linux"
    && stdenv.hostPlatform.system != "i686-linux"
    && !stdenv.buildPlatform.isMusl
    && !stdenv.hostPlatform.isMusl
    && lib.elem stdenv.buildPlatform.system mlton.meta.platforms
    && lib.elem stdenv.hostPlatform.system mlton.meta.platforms;
```
