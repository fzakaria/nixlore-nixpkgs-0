From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 10:30:52 +0000
Message-ID: <543303.rc3673308050@nixpkgs.nixlore.dev>
In-Reply-To: <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3673308050
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +      }
> +      {
> +        assertion = config.boot.kernel.sysctl."net.core.bpf_jit_enable" or 1 == 1;
> +        message = "bpfilter requires the eBPF JIT compiler to run. Ensure boot.kernel.sysctl.\"net.core.bpf_jit_enable\" is not set to 0.";
> +      }
> +      {
> +        assertion = !lib.elem "bpfilter" config.boot.blacklistedKernelModules;
> +        message = "bpfilter";

Could you add some more detail here?
