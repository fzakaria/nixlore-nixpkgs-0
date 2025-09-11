From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: fix compilation with rustc 1.89.0
Date: Thu, 11 Sep 2025 15:51:48 +0000
Message-ID: <441266.rc2341547221@nixpkgs.nixlore.dev>
In-Reply-To: <441266.patch.fda4f81cee35@nixpkgs.nixlore.dev>
References: <441266@nixpkgs.nixlore.dev> <441266.patch.fda4f81cee35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441266#discussion_r2341547221
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovely-injector/package.nix b/pkgs/by-name/lo/lovely-injector/package.nix
> @@ -8,17 +9,29 @@
> [...]
>      repo = "lovely-injector";
>      tag = "v${version}";
>      hash = "sha256-j03/DOnLFfFYTwGGh+7BalS779jyg+p0UqtcTTyHgv4=";
>    };
> 
> +  # Apply retour patch to the vendored crate
> +  postPatch = ''
> +    patch -p1 -d "/build/lovely-injector-${version}-vendor/retour-0.4.0-alpha.2" < ${retourPatch}

```suggestion
    patch -p1 -d "../lovely-injector-${version}-vendor/retour-0.4.0-alpha.2" < ${retourPatch}
```
`/build` is not guaranteed to be the build path, especially on macOS.
