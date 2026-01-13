From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_rt_*: updates
Date: Tue, 13 Jan 2026 12:38:11 +0000
Message-ID: <478421.rc2686240928@nixpkgs.nixlore.dev>
In-Reply-To: <478421.rc2678718657@nixpkgs.nixlore.dev>
References: <478421@nixpkgs.nixlore.dev> <478421.rc2678718657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478421#discussion_r2686240928
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-rt-6.12.nix b/pkgs/os-specific/linux/kernel/linux-rt-6.12.nix
> @@ -0,0 +1,67 @@
> [...]
> +          name = "rt";
> +          patch = fetchurl {
> +            url = "mirror://kernel/linux/kernel/projects/rt/${branch}/older/patch-${version}.patch.xz";
> +            hash = "sha256-+mjg+g8EkSWxudBVjRf1fsW6dNO63XJ2/3y0VQqfGzQ=";
> +          };
> +        };
> +      in
> +      [ rt-patch ] ++ kernelPatches;

>6.18 seems to no longer need any patches though, just said config options to be enabled. That's why the linux-rt-stable tree only goes until 6.12, it seems as if 6.13 and onward has the necessary patches.

What is weird is that all versions from 6.13 up to 6.17 still have files posted, just 6.18 doesn't(yet)
https://mirrors.edge.kernel.org/pub/linux/kernel/projects/rt/6.13
https://mirrors.edge.kernel.org/pub/linux/kernel/projects/rt/6.14
https://mirrors.edge.kernel.org/pub/linux/kernel/projects/rt/6.15
https://mirrors.edge.kernel.org/pub/linux/kernel/projects/rt/6.16
https://mirrors.edge.kernel.org/pub/linux/kernel/projects/rt/6.17
