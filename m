From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OVMF-{amdsev,inteltdx}: init
Date: Mon, 20 Jul 2026 06:28:21 +0000
Message-ID: <538928.rc3612373952@nixpkgs.nixlore.dev>
In-Reply-To: <538928.rc3570839424@nixpkgs.nixlore.dev>
References: <538928@nixpkgs.nixlore.dev> <538928.rc3570839424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538928#discussion_r3612373952
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/OVMF-amdsev/package.nix b/pkgs/by-name/ov/OVMF-amdsev/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    mergedFirmware = "${finalAttrs.finalPackage.fd}/FV/OVMF.amdsev.fd";
> +  };
> +
> +  meta = {
> +    description = "UEFI firmware with AMD SEV, SEV-ES and SEV-SNP support, direct kernel boot only";
> +    homepage = "https://github.com/tianocore/tianocore.github.io/wiki/OVMF";
> +    license = lib.licenses.bsd2;
> +    platforms = builtins.filter (lib.hasPrefix "x86_64-") edk2.meta.platforms;

Yeah I was a bit thrown off by the darwin/windows/... entries. 

> explicitly filter on what edk2 supports anyway

Yeah makes sense.
