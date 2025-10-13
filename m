From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Mon, 13 Oct 2025 09:16:11 +0000
Message-ID: <450675.rc2425665118@nixpkgs.nixlore.dev>
In-Reply-To: <450675.r3330618742@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev> <450675.r3330618742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#discussion_r2425665118
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -185,14 +185,16 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
> [...]
> -      cd ${buildPrefix}/FV
> -      cp QEMU_EFI.fd ${fwPrefix}_CODE.fd
> -      cp QEMU_VARS.fd ${fwPrefix}_VARS.fd
> -      )
> -    ''
> -    + lib.optionalString stdenv.hostPlatform.isAarch ''
> +    lib.optionalString
> +      ((stdenv.hostPlatform.isAarch || stdenv.hostPlatform.isLoongArch64) && !(fwPrefix == "CLOUDHV"))

```suggestion
      ((stdenv.hostPlatform.isAarch || stdenv.hostPlatform.isLoongArch64) && (fwPrefix != "CLOUDHV"))
```
Ditto for the second boolean expression below.
