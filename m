From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakapi: 1.14.1 -> 1.15.0
Date: Fri, 05 Sep 2025 14:53:40 +0000
Message-ID: <440427.rc2325324138@nixpkgs.nixlore.dev>
In-Reply-To: <440427.patch.6febf91f11fd@nixpkgs.nixlore.dev>
References: <440427@nixpkgs.nixlore.dev> <440427.patch.6febf91f11fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440427#discussion_r2325324138
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wakapi/package.nix b/pkgs/by-name/wa/wakapi/package.nix
> @@ -4,22 +4,23 @@
> [...]
> +  go_1_25,
>  }:
>  let
> -  version = "2.14.1";
> +  version = "2.15.0";
>  in
> -buildGoModule {
> +buildGoModule.override { go = go_1_25; } {

This should use `buildGoLatestModule` instead
```suggestion
buildGoLatestModule {
```
