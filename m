From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aks-mcp-server: fix darwin tests
Date: Mon, 31 Aug 2026 12:49:11 +0000
Message-ID: <552659.rc3894587764@nixpkgs.nixlore.dev>
In-Reply-To: <552659.patch.df4bd2f479a4@nixpkgs.nixlore.dev>
References: <552659@nixpkgs.nixlore.dev> <552659.patch.df4bd2f479a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552659#discussion_r3894587764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -49,9 +49,11 @@ buildGoModule (finalAttrs: {
>      "-skip=TestClient"
>    ];
>  
> -  postInstall = ''
> -
> +  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''

```suggestion
  # ebpf is a linux only feature
  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
```
