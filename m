From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better defaults for Intel graphics
Date: Thu, 12 Mar 2026 06:57:37 +0000
Message-ID: <498208.rc2922673256@nixpkgs.nixlore.dev>
In-Reply-To: <498208.patch.3fa3df38d353@nixpkgs.nixlore.dev>
References: <498208@nixpkgs.nixlore.dev> <498208.patch.3fa3df38d353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498208#discussion_r2922673256
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/graphics/intel.nix b/nixos/modules/hardware/facter/graphics/intel.nix
> @@ -0,0 +1,77 @@
> [...]
> +          # QSV/VPL runtime for Tiger Lake+
> +          vpl-gpu-rt
> +          # OpenCL (NEO) for Xe GPUs
> +          intel-compute-runtime
> +        ]
> +      else
> +        [ intel-vaapi-driver ];
> +

please introduce detected option for the needed gpu driver so that users can debug/override. I was thinking of a enum option: `i965 | xe`. There are laptops out there that are older but they still support xe.
