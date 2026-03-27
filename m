From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scrutiny*: 0.8.1 -> 1.9.1; change upstream; add new ZFS collector
Date: Fri, 27 Mar 2026 00:49:07 +0000
Message-ID: <481809.rc2998429492@nixpkgs.nixlore.dev>
In-Reply-To: <481809.patch.3d83e50bd8f1@nixpkgs.nixlore.dev>
References: <481809@nixpkgs.nixlore.dev> <481809.patch.3d83e50bd8f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481809#discussion_r2998429492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
> @@ -7,46 +7,44 @@
> [...]
> -  };
> -
> -  frontend = buildNpmPackage {
> -    inherit version;
> -    pname = "${pname}-webapp";
> -    src = "${src}/webapp/frontend";
> +  frontend =
> +    finalAttrs:

That is a weird pattern I haven't seen before. I would advise to move pname back into the let in.
