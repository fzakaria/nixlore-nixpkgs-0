From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Thu, 04 Dec 2025 13:12:00 +0000
Message-ID: <450675.rc2589028394@nixpkgs.nixlore.dev>
In-Reply-To: <450675.patch.66ee3dd76ddc@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev> <450675.patch.66ee3dd76ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#discussion_r2589028394
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
> @@ -1,7 +1,153 @@
> [...]
> +  meta = {
> +    description = "Sample UEFI firmware for Cloud Hypervisor and KVM";
> +    homepage = "https://github.com/tianocore/tianocore.github.io/wiki/OVMF";
> +    license = lib.licenses.bsd2;
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +    ];

Since this doesn't require an operating system to run, it probably makes sense to mark it as running on every platform for the architectures it supports. (meta.platforms is about which platforms it can be run on, not which ones can build it.)

(And then the meta.broken attribute should be preserved from OVMF, assuming this has the same problem.)
