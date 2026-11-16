From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Mon, 16 Nov 2026 18:17:08 +0000
Message-ID: <551532.rc4589663256@nixpkgs.nixlore.dev>
In-Reply-To: <551532.patch.a3e6c67ffcec@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev> <551532.patch.a3e6c67ffcec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#discussion_r4589663256
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix
> @@ -44,16 +49,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +      proton-core
> +      proton-keyring-linux
> +      proton-vpn-api-core
> +      requests
> +      pycairo
> +      pygobject3
> +    ]
> +    ++ lib.optional withSplitTunneling proton-vpn-daemon;

```suggestion
    ++ lib.optionals withSplitTunneling [
      proton-vpn-daemon
    ];
```
Nit: prefer `lib.optionals`.
