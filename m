From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Tue, 13 Jan 2026 18:41:08 +0000
Message-ID: <470035.rc2687624101@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2687624101
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,350 @@
> [...]
> +  # This hardening option causes compilation errors when compiling for amdgcn, spirv and others
> +  # Must be disabled during intel-llvm's own build (especially for libdevice)
> +  hardeningDisable = [ "zerocallusedregs" ];
> +
> +  # Without this it fails to link to hwloc, despite it being in the buildInputs
> +  NIX_LDFLAGS = "-lhwloc";
> +
> +  requiredSystemFeatures = [ "big-parallel" ];

Is this really necessary? This should also be build-able without big-parallel.
