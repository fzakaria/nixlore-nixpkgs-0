From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Thu, 04 Dec 2025 13:10:09 +0000
Message-ID: <450675.rc2589021936@nixpkgs.nixlore.dev>
In-Reply-To: <450675.patch.66ee3dd76ddc@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev> <450675.patch.66ee3dd76ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#discussion_r2589021936
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
> @@ -1,7 +1,153 @@
> [...]
> +      "-D TPM2_ENABLE"
> +      "-D TPM2_CONFIG_ENABLE"
> +    ];
> +
> +  buildConfig = if debug then "DEBUG" else "RELEASE";
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Qunused-arguments";
> +
> +  # env.PYTHON_COMMAND = "python3";

Should this still be here?
