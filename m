From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.13.0 -> 8.14.0
Date: Sun, 14 Jun 2026 08:20:31 +0000
Message-ID: <531481.rc3409242477@nixpkgs.nixlore.dev>
In-Reply-To: <531481.patch.9f0e511369be@nixpkgs.nixlore.dev>
References: <531481@nixpkgs.nixlore.dev> <531481.patch.9f0e511369be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531481#discussion_r3409242477
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
> @@ -53,14 +55,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "--arch"
> +    stdenv.hostPlatform.node.arch
> +    "--platform"
> +    stdenv.hostPlatform.node.platform
> +  ];
> +
> +  postBuild = ''
> +    pnpm run build

It feels a bit funny that we run build in `postBuild` but prebuildify in `buildPhase`, wouldn't it make more sense to run prebuildify in `preBuild` and leave the default `buildPhase`?
