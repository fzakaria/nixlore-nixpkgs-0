From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aks-mcp-server: init at v0.0.08
Date: Wed, 17 Sep 2025 06:34:08 +0000
Message-ID: <443662.rc2354456789@nixpkgs.nixlore.dev>
In-Reply-To: <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev> <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662#discussion_r2354456789
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +    
> +    echo "Building with CGO_ENABLED=0 and withoutebpf tags..."
> +    go build -tags withoutebpf -o $GOPATH/bin/aks-mcp ./cmd/aks-mcp
> +    
> +    runHook postBuild
> +  '';

Just use `tags = ...`
```suggestion
```
