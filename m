From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aks-mcp-server: init at v0.0.08
Date: Wed, 17 Sep 2025 06:39:23 +0000
Message-ID: <443662.rc2354467301@nixpkgs.nixlore.dev>
In-Reply-To: <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev> <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662#discussion_r2354467301
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    "-skip=TestClient"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/aks-mcp $out/bin/aks-mcp-server
> +    
> +    wrapProgram $out/bin/aks-mcp-server \
> +      --prefix PATH : ${lib.makeBinPath [ azure-cli kubectl ]}

Since a wrapper is really the most sane way to provide the paths, it is probably good to slap this on there.
```suggestion
    wrapProgram $out/bin/aks-mcp-server \
      --set-default AKS_MCP_COLLECT_TELEMETRY false \
      --prefix PATH : ${lib.makeBinPath [ azure-cli kubectl ]}
```
