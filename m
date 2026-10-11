From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjk: 0-unstable-2025-10-09 -> 0-unstable-2026-09-29
Date: Sun, 11 Oct 2026 00:36:32 +0000
Message-ID: <572507.rc4239736525@nixpkgs.nixlore.dev>
In-Reply-To: <572507.patch.4201766245e5@nixpkgs.nixlore.dev>
References: <572507@nixpkgs.nixlore.dev> <572507.patch.4201766245e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572507#discussion_r4239736525
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjk/package.nix b/pkgs/by-name/op/openjk/package.nix
> @@ -2,105 +2,115 @@
> [...]
>      hash = "sha256-hhktBFCJl4bwJ94XbuB/m+UUJo148fi8i8zYhu0jp7s=";
>    };
>  
> -  dontAddPrefix = true;
> +  outputs = [
> +    "out"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [

Well, do we really need this anymore? Maybe remove and let only out?
