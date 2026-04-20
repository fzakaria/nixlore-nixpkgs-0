From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Mon, 20 Apr 2026 06:22:52 +0000
Message-ID: <470035.rc3108643134@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r3108643134
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,328 @@
> [...]
> +    # This may be related to the fork not supporting building shared libraries;
> +    #  https://github.com/intel/llvm/issues/19060
> +    (zstd.override { static = true; })
> +  ]
> +  ++ unified-runtime.buildInputs;
> +
> +  propagatedBuildInputs = [
> +    zstd

Shouldn't this be `(zstd.override { static = true; })`? If so, maybe create a `zstdStatic` above under `let`-`in`. I wonder in general: Why do you need to propagate it?
