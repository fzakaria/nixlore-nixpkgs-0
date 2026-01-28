From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Wed, 28 Jan 2026 07:22:50 +0000
Message-ID: <470035.rc2735200765@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2735200765
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unified-runtime.nix b/pkgs/by-name/in/intel-llvm/unified-runtime.nix
> @@ -0,0 +1,187 @@
> [...]
> +  ++ lib.optionals finalAttrs.doCheck [
> +    gtest
> +    lit
> +    filecheck
> +  ];
> +
> +  # Without this it fails to link to hwloc, despite it being in the buildInputs
> +  NIX_LDFLAGS = "-lhwloc";

This sounds like the CMake or pkg-config files are wrong. Should fix it instead of doing this.
