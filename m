From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Fri, 30 Jan 2026 17:27:11 +0000
Message-ID: <483360.rc2747264891@nixpkgs.nixlore.dev>
In-Reply-To: <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2747264891
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    assertions = [
> +      {
> +        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.12";
> +        message = "SCX is only supported on kernel version >= 6.12.";
> +      }
> +      {
> +        assertion = !(cfg.enable && config.services.scx_loader.enable);

This is wrong, with the way it's written, it will try to compare the same values (and there is a typo, using an `_` instead of `-` like in the service declaration.

It should be comparing `cfg.enable` with `services.scx.enable`.
