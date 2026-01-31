From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Sat, 31 Jan 2026 15:07:54 +0000
Message-ID: <483360.rc2749661554@nixpkgs.nixlore.dev>
In-Reply-To: <483360.rc2747281530@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.rc2747281530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2749661554
X-GitHub-Login: Gliczy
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

This is more of a nitpick and I'm not sure if there is any consensus on what wording to use here, so you can ignore this if you believe your wording is better.

But, since both services can be configured without conflicts as long as they are not both enabled at the same time,  I think it makes more sense.
