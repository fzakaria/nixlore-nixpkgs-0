From: "GnomedDev" <GnomedDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azahar: Fix packaging issues on MacOS
Date: Mon, 23 Mar 2026 19:09:15 +0000
Message-ID: <502181.rc2977031159@nixpkgs.nixlore.dev>
In-Reply-To: <502181.rc2972141562@nixpkgs.nixlore.dev>
References: <502181@nixpkgs.nixlore.dev> <502181.rc2972141562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502181#discussion_r2977031159
X-GitHub-Login: GnomedDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -145,10 +147,20 @@ stdenv.mkDerivation (finalAttrs: {
>      (cmakeBool "ENABLE_SSE42" enableSSE42)
>    ];
>  
> +  installPhase = optionalString stdenv.isDarwin ''

Called preInstall and postInstall hooks in 1fefaf1. I believe that this is the act of installing on MacOS, so it should be in the installPhase, not a hook.
