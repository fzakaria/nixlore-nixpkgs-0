From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gremlin-console: add riscv64-linux support
Date: Wed, 09 Dec 2026 10:58:07 +0000
Message-ID: <599775.rc4855398946@nixpkgs.nixlore.dev>
In-Reply-To: <599775.rc4855234080@nixpkgs.nixlore.dev>
References: <599775@nixpkgs.nixlore.dev> <599775.rc4855234080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599775#discussion_r4855398946
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gremlin-console/package.nix b/pkgs/by-name/gr/gremlin-console/package.nix
> @@ -4,9 +4,10 @@
>    stdenv,
>    makeWrapper,
>    openjdk11,
> +  openjdk17,
>  }:
>  let
> -  openjdk = openjdk11;
> +  openjdk = if lib.meta.availableOn stdenv.hostPlatform openjdk11 then openjdk11 else openjdk17;

Hi,

openjdk11 is not available on riscv64.

Best Regards
