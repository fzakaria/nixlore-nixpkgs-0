From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sat, 04 Jul 2026 13:45:46 +0000
Message-ID: <491344.rc3523288417@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3523288417
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    owner = "Nexus-Mods";
> +    repo = "Vortex";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-1g68wgbqb9ymlispwph9r9zk86jgq81i3zm7j5y848dh73zz0705";
> +  };
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;

1. We are supposed to pass `fetchPnpmDeps` the `pnpm` package we're using
2. We can pass it the actual package, instead of having it lookup our package from `pkgs.${pname}`


```suggestion
    inherit (finalAttrs) pname version src;
    inherit pnpm;
    pkg = finalAttrs.finalPackage
```

As per:

> It is recommended to pin pnpm to a major version, due to regular breaking changes in the store format
> The latest major version is always available under `pkgs.pnpm`

We should also add at the top of the file:

```nix
let
  pnpm = pnpm_11;
in
```

See: https://nixos.org/manual/nixpkgs/unstable/#javascript-pnpm
