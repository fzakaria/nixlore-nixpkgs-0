From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubase: init at 0-unstable-2024-03-07
Date: Thu, 25 Sep 2025 10:16:57 +0000
Message-ID: <445994.rc2378560943@nixpkgs.nixlore.dev>
In-Reply-To: <445994.patch.81dde829f603@nixpkgs.nixlore.dev>
References: <445994@nixpkgs.nixlore.dev> <445994.patch.81dde829f603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445994#discussion_r2378560943
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ub/ubase/package.nix b/pkgs/by-name/ub/ubase/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ libxcrypt ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +  buildFlags = [ "ubase-box" ];
> +  installTargets = [ "ubase-box-install" ];
> +

```suggestion
  postInstall = ''
    install -D --mode=0755 ubase-box "$out/bin/ubase-box"
  '';
```
