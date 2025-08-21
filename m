From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Thu, 21 Aug 2025 09:52:49 +0000
Message-ID: <435345.rc2290528913@nixpkgs.nixlore.dev>
In-Reply-To: <435345.patch.55e3abc8692b@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev> <435345.patch.55e3abc8692b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#discussion_r2290528913
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
> @@ -0,0 +1,192 @@
> [...]
> +  buildPackages,
> +  pkgsBuildTarget,
> +  targetPackages,
> +  testers,
> +  skopeo,
> +  buildGoModule,
> +  bootstrap,
> +  isGccBootstrap ? false,

Is an explicit `isGccBootstrap` necessary or can we identify that from the `boostrap` arg provided?

E.g. `pname` != `go`, `meta.mainProgram` != `go` / `meta.mainProgram` == `gccgo`?
