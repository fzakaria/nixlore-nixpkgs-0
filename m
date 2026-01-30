From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rumdl: 0.1.2 -> 0.1.8
Date: Fri, 30 Jan 2026 19:47:07 +0000
Message-ID: <485206.rc2747743495@nixpkgs.nixlore.dev>
In-Reply-To: <485206.patch.d2c4a8bb899a@nixpkgs.nixlore.dev>
References: <485206@nixpkgs.nixlore.dev> <485206.patch.d2c4a8bb899a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485206#discussion_r2747743495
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

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

Nop, but look nicer.
