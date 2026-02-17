From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: fix cross compilation on riscv
Date: Tue, 17 Feb 2026 14:48:18 +0000
Message-ID: <490363.rc2817437980@nixpkgs.nixlore.dev>
In-Reply-To: <490363.patch.1262a9bcf735@nixpkgs.nixlore.dev>
References: <490363@nixpkgs.nixlore.dev> <490363.patch.1262a9bcf735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490363#discussion_r2817437980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
> @@ -87,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ninja
>      pkg-config
>    ]
> -  ++ lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isFreeBSD) [
> +  ++ lib.optionals (withDevDoc) [

```suggestion
  ++ lib.optionals withDevDoc [
```
