From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {stdenv,darwin.*,apple-sdk,ld64}: drop `x86_64-darwin` support
Date: Fri, 26 Jun 2026 11:42:24 +0000
Message-ID: <535508.rc3481141214@nixpkgs.nixlore.dev>
In-Reply-To: <535508.patch.c84755936aa2@nixpkgs.nixlore.dev>
References: <535508@nixpkgs.nixlore.dev> <535508.patch.c84755936aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535508#discussion_r3481141214
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/plists.nix b/pkgs/by-name/ap/apple-sdk/common/plists.nix
> @@ -28,26 +28,24 @@ let
> [...]
>        ];
>        ArchitectureSetting = "ARCHS_STANDARD";
>      }
>      {
>        Identifier = "Universal";
>        Type = "Architecture";
> -      Name = "Universal (Apple Silicon, 64-bit Intel)";
> +      Name = "Universal (Apple Silicon)";

"Universal" feels like a misnomer if it supports only a single arch, should it be removed instead? Or maybe have it as:
```suggestion
      Name = "Universal (incl. Apple Silicon)";
```
