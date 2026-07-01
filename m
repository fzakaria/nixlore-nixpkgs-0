From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systems: rename extant wasi targets to wasip1
Date: Wed, 01 Jul 2026 17:11:43 +0000
Message-ID: <537429.rc3507816993@nixpkgs.nixlore.dev>
In-Reply-To: <537429.rc3507735873@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev> <537429.rc3507735873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429#discussion_r3507816993
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -390,8 +390,11 @@ rec {
> [...]
> -    isWasi = {
> -      kernel = kernels.wasi;
> +    isWasi = [
> +      { kernel = kernels.wasip1; }
> +    ];
> +    isWasiP1 = {
> +      kernel = kernels.wasip1;
>      };

Have a look at the wasip2 PR, where it makes a lot more sense for parallelism purposes, maybe? It does have two in-tree uses and I expect that to grow as things need to distinguish p1 from p2.
