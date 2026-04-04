From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beans: add shell completions
Date: Sat, 04 Apr 2026 18:37:55 +0000
Message-ID: <506621.rc3035904744@nixpkgs.nixlore.dev>
In-Reply-To: <506621.patch.72cb6d9d1107@nixpkgs.nixlore.dev>
References: <506621@nixpkgs.nixlore.dev> <506621.patch.72cb6d9d1107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506621#discussion_r3035904744
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beans/package.nix b/pkgs/by-name/be/beans/package.nix
> @@ -18,13 +19,22 @@ buildGoModule (finalAttrs: {
> [...]
>    ldflags = [
>      "-s"
>      "-X github.com/hmans/beans/cmd.version=${finalAttrs.version}"
>      "-X github.com/hmans/beans/cmd.commit=${finalAttrs.src.rev}"
>      "-X github.com/hmans/beans/cmd.date=unknown"
>    ];
>  
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
