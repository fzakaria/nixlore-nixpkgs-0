From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 51.1 -> 52.0
Date: Fri, 29 May 2026 14:29:36 +0000
Message-ID: <520434.rc3324981326@nixpkgs.nixlore.dev>
In-Reply-To: <520434.rc3248687841@nixpkgs.nixlore.dev>
References: <520434@nixpkgs.nixlore.dev> <520434.rc3248687841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520434#discussion_r3324981326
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

https://github.com/cloud-hypervisor/cloud-hypervisor/issues/8296
