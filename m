From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Mon, 19 Jan 2026 10:09:27 +0000
Message-ID: <479322.rc2704095198@nixpkgs.nixlore.dev>
In-Reply-To: <479322.patch.bb79e972f980@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev> <479322.patch.bb79e972f980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#discussion_r2704095198
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/musl/static.nix
> @@ -0,0 +1,93 @@
> [...]
> +      --enable-wrapper
> +
> +    # Build
> +    make -j $NIX_BUILD_CORES
> +
> +    # Install
> +    make -j $NIX_BUILD_CORES install
> +    sed -i 's|/bin/sh|${bash}/bin/bash|' $out/bin/*

```suggestion
    sed -i 's|/bin/sh|${lib.getExe bash}|' $out/bin/*
```
