From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx-loader: init at 1.1.1, add nixos module and test
Date: Wed, 24 Jun 2026 03:44:30 +0000
Message-ID: <523462.rc3464392783@nixpkgs.nixlore.dev>
In-Reply-To: <523462.rc3448416351@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev> <523462.rc3448416351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462#discussion_r3464392783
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

Update: After checking with upstream, `scx_mitosis` might soon be supported if it's dev consider it stable. The other three are not planned to be supported, especially `scx_rlfifo` and `scx_layered` due to being too experimental.
