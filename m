From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: fix riscv64-linux build
Date: Mon, 12 Oct 2026 09:16:47 +0000
Message-ID: <572828.rc4246393436@nixpkgs.nixlore.dev>
In-Reply-To: <572828.patch.53875a1c78a0@nixpkgs.nixlore.dev>
References: <572828@nixpkgs.nixlore.dev> <572828.patch.53875a1c78a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572828#discussion_r4246393436
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
> @@ -39,6 +39,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    env.OPENSSL_NO_VENDOR = true;
>    env.ZSTD_SYS_USE_PKG_CONFIG = true;
>  
> +  # test_infra has no riscv64 support
> +  cargoBuildFlags = lib.optionals stdenv.hostPlatform.isRiscV64 [
> +    "--workspace"
> +    "--exclude"

btw, this can be removed once v54 is released because

[cloud-hypervisor/cloud-hypervisor@`3708887` (#8877)](https://github.com/cloud-hypervisor/cloud-hypervisor/pull/8877/changes/3708887b57eeea120b94d4dbf2a8e99541bfb233)

Please add a todo to the changes
