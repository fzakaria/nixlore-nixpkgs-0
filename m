From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Mon, 16 Feb 2026 23:03:49 +0000
Message-ID: <483360.rc2814314922@nixpkgs.nixlore.dev>
In-Reply-To: <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2814314922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,95 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.12";
> +        message = "SCX is only supported on kernel version >= 6.12.";
> +      }
> +      {
> +        assertion = !(cfg.enable && config.services.scx.enable);
> +        message = "services.scx and services.scx_loader cannot be enabled simultaneously. Please enable only one.";

```suggestion
        message = "services.scx and services.scx_loader cannot be enabled simultaneously. Please enable only one of them.";
```
