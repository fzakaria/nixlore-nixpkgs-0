From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: init at unstable-2025-11-14
Date: Tue, 13 Jan 2026 18:42:48 +0000
Message-ID: <470035.rc2687629444@nixpkgs.nixlore.dev>
In-Reply-To: <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
References: <470035@nixpkgs.nixlore.dev> <470035.patch.c29a1d038941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470035#discussion_r2687629444
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-llvm/unwrapped.nix b/pkgs/by-name/in/intel-llvm/unwrapped.nix
> @@ -0,0 +1,350 @@
> [...]
> +      ncsa
> +      asl20
> +      llvm-exception
> +    ];
> +    maintainers = with maintainers; [ blenderfreaky ];
> +    broken = cudaSupport;
> +    platforms = [ "x86_64-linux" ];
> +  };

Again with lib
```suggestion
  meta = {
    description = "Intel LLVM-based compiler with SYCL support";
    longDescription = ''
      Intel's LLVM-based compiler toolchain with Data Parallel C++ (DPC++)
      and SYCL support for heterogeneous computing across CPUs, GPUs, and FPGAs.
    '';
    homepage = "https://github.com/intel/llvm";
    mainProgram = "clang";
    license = with lib.licenses; [
      ncsa
      asl20
      llvm-exception
    ];
    maintainers = with lib.maintainers; [ blenderfreaky ];
    broken = cudaSupport;
    platforms = [ "x86_64-linux" ];
  };
```
