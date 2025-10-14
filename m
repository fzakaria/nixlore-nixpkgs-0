From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Tue, 14 Oct 2025 07:42:28 +0000
Message-ID: <450675.rc2428211556@nixpkgs.nixlore.dev>
In-Reply-To: <450675.patch.66ee3dd76ddc@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev> <450675.patch.66ee3dd76ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#discussion_r2428211556
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
> @@ -1,7 +1,16 @@
> [...]
> +  stdenv,
> +}:
>  
>  OVMF.override {
> -  projectDscPath = "OvmfPkg/CloudHv/CloudHvX64.dsc";
> +  projectDscPath =
> +    (lib.optionalString (stdenv.hostPlatform.isx86) "OvmfPkg/CloudHv/CloudHvX64.dsc")
> +    + (lib.optionalString (stdenv.hostPlatform.isAarch64) "ArmVirtPkg/ArmVirtCloudHv.dsc");

nit: It looks like this could be:

```suggestion
  projectDscPath =
    lib.optionalString stdenv.hostPlatform.isx86 "OvmfPkg/CloudHv/CloudHvX64.dsc"
    + lib.optionalString stdenv.hostPlatform.isAarch64 "ArmVirtPkg/ArmVirtCloudHv.dsc";
```
