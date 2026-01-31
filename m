From: "name-tar-xz" <name-tar-xz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Sat, 31 Jan 2026 09:30:54 +0000
Message-ID: <483360.rc2749261219@nixpkgs.nixlore.dev>
In-Reply-To: <483360.rc2747281530@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.rc2747281530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2749261219
X-GitHub-Login: name-tar-xz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,89 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.12";
> +        message = "SCX is only supported on kernel version >= 6.12.";
> +      }
> +      {
> +        assertion = !(cfg.enable && config.services.scx_loader.enable);
> +        message = "services.scx and services.scx_loader cannot be enabled simultaneously. Please enable only one.";

I'm not sure if .enable is enabled is good wording.
service.x cannot be enabled reads better.
