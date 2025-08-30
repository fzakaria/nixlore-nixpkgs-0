From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/treefmt: add nixf-diagnose
Date: Sat, 30 Aug 2025 13:00:59 +0000
Message-ID: <438559.rc2311933126@nixpkgs.nixlore.dev>
In-Reply-To: <438559.r3171024649@nixpkgs.nixlore.dev>
References: <438559@nixpkgs.nixlore.dev> <438559.r3171024649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438559#discussion_r2311933126
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/shell.nix b/shell.nix
> @@ -13,7 +13,7 @@
>  #
>  {
>    system ? builtins.currentSystem,
> -  nixpkgs ? null,
> +  nixpkgs ? ./.,

I assume this is expected, but I'll comment anyway:

Even with this, [CI is failing](https://github.com/NixOS/nixpkgs/actions/runs/17342087943/job/49237354374?pr=438559#step:5:847) with `error: unexpected argument '--ignore' found`.

I guess this is only helpful for local work and CI explicitly provides a `nixpkgs` argument?
