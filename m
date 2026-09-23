From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entire: 0.10.6 -> 0.11.3
Date: Wed, 23 Sep 2026 13:38:14 +0000
Message-ID: <565963.rc4083051488@nixpkgs.nixlore.dev>
In-Reply-To: <565963.patch.243ad3d082b3@nixpkgs.nixlore.dev>
References: <565963@nixpkgs.nixlore.dev> <565963.patch.243ad3d082b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565963#discussion_r4083051488
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
> @@ -4,23 +4,24 @@
> [...]
> +  go_1_27,
>    stdenv,
>    writableTmpDirAsHomeHook,
>    nix-update-script,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +(buildGoModule.override { go = go_1_27; }) (finalAttrs: {

please use `buildGo127Module`

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md
