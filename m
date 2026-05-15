From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 51.1 -> 52.0
Date: Fri, 15 May 2026 15:07:25 +0000
Message-ID: <520434.rc3249103777@nixpkgs.nixlore.dev>
In-Reply-To: <520434.rc3248644607@nixpkgs.nixlore.dev>
References: <520434@nixpkgs.nixlore.dev> <520434.rc3248644607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520434#discussion_r3249103777
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
> @@ -40,6 +40,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "vmm" # /dev/kvm
>    ];
>  
> +  checkFlags = [
> +    # io_uring syscalls are blocked by the Nix sandbox
> +    "--skip=io_uring"
> +    "--skip=qcow_async::unit_tests::"

Why not?  It still wouldn't be wrong to say it's blocked by the Nix sandbox.
