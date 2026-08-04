From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptvnator: init at 0.22.0
Date: Tue, 04 Aug 2026 21:49:16 +0000
Message-ID: <540929.rc3716425566@nixpkgs.nixlore.dev>
In-Reply-To: <540929.patch.e6f4ac0c31ba@nixpkgs.nixlore.dev>
References: <540929@nixpkgs.nixlore.dev> <540929.patch.e6f4ac0c31ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540929#discussion_r3716425566
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptvnator/package.nix b/pkgs/by-name/ip/iptvnator/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  electron = electron_41;
> +in
> +buildNpmPackage {
> +  inherit pname version src;
> +
> +  npmConfigHook = pnpmConfigHook;
> +
> +  npmDeps = null;

I think it is more common to use `pnpm.*Hook`s with `stdenv.mkDerivation` in such cases.
