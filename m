From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] orioledb: init at 17.20
Date: Fri, 01 May 2026 14:18:52 +0000
Message-ID: <513940.rc3173520128@nixpkgs.nixlore.dev>
In-Reply-To: <513940.patch.16d53dfcf676@nixpkgs.nixlore.dev>
References: <513940@nixpkgs.nixlore.dev> <513940.patch.16d53dfcf676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513940#discussion_r3173520128
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/wrapper.nix b/pkgs/servers/sql/postgresql/wrapper.nix
> @@ -0,0 +1,68 @@
> [...]
> +  lib,
> +  makeBinaryWrapper,
> +  postgresql,
> +}:
> +f:
> +let
> +  installedExtensions = f postgresql.pkgs;
> +  recurse = callPackage ./wrapper.nix {

What about just doing an `import` here? That way we'd notice pretty quickly when new arguments are added, but forgotten here, no?
