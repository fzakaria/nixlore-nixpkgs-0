From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx-loader: init at 1.1.1, add nixos module and test
Date: Sun, 21 Jun 2026 16:25:13 +0000
Message-ID: <523462.rc3448721089@nixpkgs.nixlore.dev>
In-Reply-To: <523462.rc3448416351@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev> <523462.rc3448416351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462#discussion_r3448721089
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,95 @@
> [...]
> +      {
> +        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.12";
> +        message = "SCX is only supported on kernel version 6.12 and above.";
> +      }
> +      {
> +        assertion = !config.services.scx.enable;
> +        message = "services.scx and services.scx_loader cannot be enabled simultaneously. Please enable only one of them.";
> +      }

I was thinking about it.

The "old" module technically still has some relevance, since it can be used to load any of our packaged scx schedulers (meaning any `scx.cscheds` or `scx.rustscheds`), while the `scx-loader` service can only load a subset of `scx.rustscheds` (missing `scx_chaos`, `scx_layered`, `scx_mitosis` and `scx_rlfifo`).

AFAIK the cscheds are not really used, and have even been split from the main scx repo. As for the missing rustscheds, I have done a quick search on github, and have found only one user of any of the missing rustscheds. I also searched for cscheds usage while I was at it, and found no users.

So I think we can go on and remove the old service, we might even want to drop the `scx.cscheds` package in the future.

P.S. I'm going to look into adding support for the missing rustscheds in `scx-loader`.
