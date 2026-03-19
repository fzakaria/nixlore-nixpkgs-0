From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/facter: better defaults for Intel graphics
Date: Thu, 19 Mar 2026 09:11:55 +0000
Message-ID: <498208.rc2958742887@nixpkgs.nixlore.dev>
In-Reply-To: <498208.rc2922673256@nixpkgs.nixlore.dev>
References: <498208@nixpkgs.nixlore.dev> <498208.rc2922673256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498208#discussion_r2958742887
X-GitHub-Login: yajo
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

I see the value for debugging and override purposes. I was thinking about a simpler approach: a `driver` option that defaults to auto-detection (which is the current behavior), but lets users pick between `i965` and `iHD` explicitly. This way:

- Auto-detection (default): picks based on CPU model, same as now
- `i965`: forces legacy driver (pre-Broadwell use case)
- `iHD`: forces modern driver (Broadwell+)

Would that work for your use case? Note that we always install `intel-media-driver` for Broadwell+ and `intel-vaapi-driver` for older — it is just the `LIBVA_DRIVER_NAME` that would differ in your override.
