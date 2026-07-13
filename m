From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OVMF-{amdsev,inteltdx}: init
Date: Mon, 13 Jul 2026 13:03:30 +0000
Message-ID: <538928.rc3570839424@nixpkgs.nixlore.dev>
In-Reply-To: <538928.patch.39e9d62cea52@nixpkgs.nixlore.dev>
References: <538928@nixpkgs.nixlore.dev> <538928.patch.39e9d62cea52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538928#discussion_r3570839424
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

```
nix-repl> builtins.filter (lib.hasPrefix "x86_64-") outputs.legacyPackages.x86_64-linux.edk2.meta.platforms
[
  "x86_64-cygwin"
  "x86_64-darwin"
  "x86_64-freebsd"
  "x86_64-genode"
  "x86_64-solaris"
  "x86_64-linux"
  "x86_64-netbsd"
  "x86_64-none"
  "x86_64-openbsd"
  "x86_64-redox"
  "x86_64-windows"
  "x86_64-uefi"
]
```

Is that actually the intention?
