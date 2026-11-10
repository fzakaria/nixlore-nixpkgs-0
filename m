From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix cross build
Date: Tue, 10 Nov 2026 15:42:16 +0000
Message-ID: <582300.rc4526974861@nixpkgs.nixlore.dev>
In-Reply-To: <582300.patch.b78012d61efe@nixpkgs.nixlore.dev>
References: <582300@nixpkgs.nixlore.dev> <582300.patch.b78012d61efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582300#discussion_r4526974861
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -69,11 +72,13 @@ stdenv.mkDerivation (finalAttrs: {
>      "dev"
>    ];
>  
> +  env.${if stdenv.hostPlatform.isStatic then "GOFLAGS" else null} = "-ldflags=-linkmode=external";

```suggestion
  env.GOFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-ldflags=-linkmode=external";
```
since we're not rebuild-avoidance-ing anymore.
