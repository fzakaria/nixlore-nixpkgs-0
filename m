From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: fix fallback to default X11 cursor
Date: Thu, 15 Jan 2026 19:12:10 +0000
Message-ID: <479767.rc2695629545@nixpkgs.nixlore.dev>
In-Reply-To: <479767.patch.cfd5a5e7e8a2@nixpkgs.nixlore.dev>
References: <479767@nixpkgs.nixlore.dev> <479767.patch.cfd5a5e7e8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479767#discussion_r2695629545
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -62,7 +62,7 @@ jdk.overrideAttrs (oldAttrs: rec {
>      hash = "sha256-P2boCbGB66X8LB4sZHGFO8lqHbv6F4kqGVMGBd9yKu0=";
>    };
>  
> -  env = {
> +  env = (oldAttrs.env or { }) // {

Note that these parens are redundant, `or` is a very "high precedence" operator, so this is equivalent:

```suggestion
  env = oldAttrs.env or { } // {
```
