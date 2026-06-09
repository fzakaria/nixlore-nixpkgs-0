From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: migrate to by-name
Date: Tue, 09 Jun 2026 14:17:05 +0000
Message-ID: <529731.rc3381345827@nixpkgs.nixlore.dev>
In-Reply-To: <529731.rc3381075722@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev> <529731.rc3381075722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731#discussion_r3381345827
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knock/package.nix b/pkgs/by-name/kn/knock/package.nix
> @@ -5,14 +5,16 @@
> [...]
>  }:
>  
> -buildGoModule rec {
> +buildGoModule (finalAttrs: {
>    pname = "knock";
>    version = "0.0.2";
>  
> +  __structuredAttrs = true;

Yep (otherwise nixpkgs-vet would error here)
