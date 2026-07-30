From: "TheOddler" <TheOddler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Thu, 30 Jul 2026 15:44:17 +0000
Message-ID: <491344.rc3684132427@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3684132427
X-GitHub-Login: TheOddler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +  ];
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    pname = "${finalAttrs.pname}-pnpm-deps";
> +    inherit (finalAttrs) version src;
> +    inherit pnpm;
> +    fetcherVersion = 4;
> +    hash = "sha256-iTeMC/DnMwKN3DhWMikywKcrExmmAcYl6tzmCPt7noY=";

Just tried to install this, and I'm getting this error:

```
error: hash mismatch in fixed-output derivation '/nix/store/0abfvqdfb9ymppgg4h18w8045mc6iz1m-vortex-pnpm-deps-pnpm-deps.drv':
         specified: sha256-iTeMC/DnMwKN3DhWMikywKcrExmmAcYl6tzmCPt7noY=
            got:    sha256-5mnmVYTO7a+vZ4Cr3WrlB9fseBr8QRIFWucv/8CbTA8=
```

Looks similar to the previous error I got, but with different hashes. Is this something on my end? Or it looks like vortex was just updated to 2.4.2?
