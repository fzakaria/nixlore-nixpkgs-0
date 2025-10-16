From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Thu, 16 Oct 2025 17:05:41 +0000
Message-ID: <450675.rc2436758756@nixpkgs.nixlore.dev>
In-Reply-To: <450675@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#discussion_r2436758756
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -185,14 +185,16 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
> [...]
> +      ''
> +        (
> +        cd ${buildPrefix}/FV
> +        cp QEMU_EFI.fd ${fwPrefix}_CODE.fd
> +        cp QEMU_VARS.fd ${fwPrefix}_VARS.fd
> +        )
> +      ''
> +    + lib.optionalString (stdenv.hostPlatform.isAarch && (fwPrefix != "CLOUDHV")) ''

These conditionals are starting to look like a bit of a lack of separation of concerns.  Maybe at this point it would make more sense to just decouple OVMF and OVMF-cloud-hypervisor?
