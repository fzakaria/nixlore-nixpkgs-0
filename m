From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Mon, 20 Oct 2025 11:38:20 +0000
Message-ID: <450675.rc2444764408@nixpkgs.nixlore.dev>
In-Reply-To: <450675.rc2436758756@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev> <450675.rc2436758756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#discussion_r2444764408
X-GitHub-Login: messemar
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

I can do this. Are there any concerns from the OVMF maintainers regarding a separation of OVMF and OVMF-cloud hypervisor ?  @SigmaSquadron @adamcstephens
