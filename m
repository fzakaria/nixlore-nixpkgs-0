From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgdog: fix build
Date: Fri, 13 Nov 2026 18:00:59 +0000
Message-ID: <587719.rc4566827693@nixpkgs.nixlore.dev>
In-Reply-To: <587719.rc4566571403@nixpkgs.nixlore.dev>
References: <587719@nixpkgs.nixlore.dev> <587719.rc4566571403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587719#discussion_r4566827693
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgdog/package.nix b/pkgs/by-name/pg/pgdog/package.nix
> @@ -11,6 +11,7 @@
>    pkg-config,
>    readline,
>    rustPlatform,
> +  rust-jemalloc-sys,

Yeah, it requires symbols to not have the jemalloc prefix. At least in pgdog's dependencies, they have an `unprefixed malloc` crate feature:

https://github.com/pgdogdev/pgdog/blob/1047c581cda2da313dc620ed833ac7889d8b6e3e/pgdog/Cargo.toml#L96
