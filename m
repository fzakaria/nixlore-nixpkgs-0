From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix cross build
Date: Mon, 02 Nov 2026 18:31:34 +0000
Message-ID: <582300.rc4446218620@nixpkgs.nixlore.dev>
In-Reply-To: <582300.patch.b78012d61efe@nixpkgs.nixlore.dev>
References: <582300@nixpkgs.nixlore.dev> <582300.patch.b78012d61efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582300#discussion_r4446218620
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
> @@ -67,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "dev"
>    ];
>  
> +  env.${if stdenv.hostPlatform.isStatic then "GOFLAGS" else null} = "ldflags=-linkmode=external";

```suggestion
  env.${if stdenv.hostPlatform.isStatic then "GOFLAGS" else null} = "-ldflags=-linkmode=external";
```
