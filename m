From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wusel: init of package and module
Date: Sat, 03 Oct 2026 16:46:26 +0000
Message-ID: <562467.rc4173980051@nixpkgs.nixlore.dev>
In-Reply-To: <562467.patch.e107847bfc72@nixpkgs.nixlore.dev>
References: <562467@nixpkgs.nixlore.dev> <562467.patch.e107847bfc72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562467#discussion_r4173980051
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wusel/package.nix b/pkgs/by-name/wu/wusel/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +    cp -r $src/integration/nautilus /tmp/wusel-nautilus-build
> +    chmod -R u+w /tmp/wusel-nautilus-build
> +    make -C /tmp/wusel-nautilus-build \
> +      PKG=libnautilus-extension-4
> +  '';
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    pushd $src

```suggestion
```

Can be removed if `$src` is not used
