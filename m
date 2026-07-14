From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/apparmor: Fix broken teardown procedure
Date: Tue, 14 Jul 2026 10:39:40 +0000
Message-ID: <541614.rc3578234997@nixpkgs.nixlore.dev>
In-Reply-To: <541614.rc3578163280@nixpkgs.nixlore.dev>
References: <541614@nixpkgs.nixlore.dev> <541614.rc3578163280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541614#discussion_r3578234997
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apparmor-init/package.nix b/pkgs/by-name/ap/apparmor-init/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "apparmor-init";
> +  inherit (libapparmor) version src;
> +
> +  sourceRoot = "${finalAttrs.src.name}/init";
> +
> +  patches = [
> +    (substitute {

true, i was looking for that but had forgotten the name, didn't find it by code search. Ty!
