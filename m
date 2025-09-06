From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Sat, 06 Sep 2025 16:33:25 +0000
Message-ID: <440684.rc2327877254@nixpkgs.nixlore.dev>
In-Reply-To: <440684.patch.e4a2bc9fa778@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev> <440684.patch.e4a2bc9fa778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#discussion_r2327877254
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostui/package.nix b/pkgs/by-name/os/ostui/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromSourcehut,
> +  pkg-config,
> +  mpv,
> +  ncurses,
> +}:
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
Go builder started supporting these kinda lambdas. With them, it's a bit more intuitive which comes from where, plus you can reuse implicit attrs (like `finalPackage`)
