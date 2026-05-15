From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 51.1 -> 52.0
Date: Fri, 15 May 2026 15:39:52 +0000
Message-ID: <520434.rc3249304905@nixpkgs.nixlore.dev>
In-Reply-To: <520434.rc3248687841@nixpkgs.nixlore.dev>
References: <520434@nixpkgs.nixlore.dev> <520434.rc3248687841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520434#discussion_r3249304905
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
> @@ -40,6 +40,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    ];
>  
> +  checkFlags = [
> +    # io_uring syscalls are blocked by the Nix sandbox
> +    "--skip=io_uring"
> +    "--skip=qcow_async::unit_tests::"
> +    # fallocate(PUNCH_HOLE) reported size depends on the host filesystem
> +    "--skip=test_query_device_size_sparse_file_punch_hole"

I tried that PR's patch, but it did not fix the failure, so it's unrelated.

This fails on x86_64, but not aarch64 which passes without disabling.

```
cloud-hypervisor-x86_64-linux> thread 'unit_tests::test_query_device_size_sparse_file_punch_hole' (4349) panicked at block/src/lib.rs:997:9:
cloud-hypervisor-x86_64-linux> assertion `left == right` failed
cloud-hypervisor-x86_64-linux>   left: 1024
cloud-hypervisor-x86_64-linux>  right: 1048576
cloud-hypervisor-x86_64-linux> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
cloud-hypervisor-x86_64-linux>
cloud-hypervisor-x86_64-linux>
cloud-hypervisor-x86_64-linux> failures:
cloud-hypervisor-x86_64-linux>     unit_tests::test_query_device_size_sparse_file_punch_hole
```
