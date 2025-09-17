From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aks-mcp-server: init at v0.0.08
Date: Wed, 17 Sep 2025 06:32:44 +0000
Message-ID: <443662.rc2354453999@nixpkgs.nixlore.dev>
In-Reply-To: <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev> <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662#discussion_r2354453999
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  CGO_ENABLED = "0";
> +  
> +  # Set build environment to use withoutebpf tags
> +  preBuild = ''
> +    export CGO_ENABLED=0
> +    export GOOS=${if stdenv.isDarwin then "darwin" else "linux"}
> +    export GOARCH=${if stdenv.hostPlatform.isAarch64 then "arm64" else "amd64"}
> +  '';

All of these are already set. Either by yourself two lines above, in stdenv, or in the go builder.
```suggestion
```
