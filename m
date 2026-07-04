From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sat, 04 Jul 2026 13:40:42 +0000
Message-ID: <491344.rc3523282066@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3523282066
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    repo = "Vortex";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-1g68wgbqb9ymlispwph9r9zk86jgq81i3zm7j5y848dh73zz0705";
> +  };
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 3;

pnpm 11 benefits from 
```suggestion
    fetcherVersion = 4;
```

See also https://github.com/NixOS/nixpkgs/pull/531657 which we may benefit from if merged
