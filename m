From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce, fallout2-ce: add darwin support
Date: Fri, 10 Oct 2025 07:03:44 +0000
Message-ID: <450547.rc2418706558@nixpkgs.nixlore.dev>
In-Reply-To: <450547.patch.7dbf768c9048@nixpkgs.nixlore.dev>
References: <450547@nixpkgs.nixlore.dev> <450547.patch.7dbf768c9048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450547#discussion_r2418706558
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
> @@ -41,6 +41,9 @@ let
>  
>      exec @out@/libexec/fallout-ce "$@"
>    '';
> +
> +  osx_arch =
> +    if stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin then "arm64" else "x86_64";

```suggestion
  osx_arch = stdenv.hostPlatform.darwinArch;
```
