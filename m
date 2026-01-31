From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rumdl: 0.1.2 -> 0.1.8
Date: Sat, 31 Jan 2026 02:11:21 +0000
Message-ID: <485206.rc2748687921@nixpkgs.nixlore.dev>
In-Reply-To: <485206.rc2747743495@nixpkgs.nixlore.dev>
References: <485206@nixpkgs.nixlore.dev> <485206.rc2747743495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485206#discussion_r2748687921
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -35,6 +41,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--profile smoke"
>    ];
>  
> +  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''

Only preferred if it actually makes a difference. For `(stdenv.buildPlatform.canExecute stdenv.hostPlatform)`, it evaluates to and only to a bool, no additional builds no nothing is involved, and when users wish to override stdenv, they don't have to go through the extra hoop of figuring out: oh, it should have been stdenvNoCC
