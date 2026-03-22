From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azahar: Fix packaging issues on MacOS
Date: Sun, 22 Mar 2026 21:48:35 +0000
Message-ID: <502181.rc2972141562@nixpkgs.nixlore.dev>
In-Reply-To: <502181.patch.1fefaf1db20c@nixpkgs.nixlore.dev>
References: <502181@nixpkgs.nixlore.dev> <502181.patch.1fefaf1db20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502181#discussion_r2972141562
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -145,10 +147,20 @@ stdenv.mkDerivation (finalAttrs: {
>      (cmakeBool "ENABLE_SSE42" enableSSE42)
>    ];
>  
> +  installPhase = optionalString stdenv.isDarwin ''

This should either be a `postInstall` or we should run pre- and post-install hooks.
```suggestion
  postInstall = optionalString stdenv.isDarwin ''
```
