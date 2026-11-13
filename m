From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ajantv2: install module through modules_install
Date: Fri, 13 Nov 2026 04:22:23 +0000
Message-ID: <587470.rc4559620396@nixpkgs.nixlore.dev>
In-Reply-To: <587470.patch.36651e1a540c@nixpkgs.nixlore.dev>
References: <587470@nixpkgs.nixlore.dev> <587470.patch.36651e1a540c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587470#discussion_r4559620396
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ajantv2/default.nix b/pkgs/os-specific/linux/ajantv2/default.nix
> @@ -21,22 +24,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    install -D ajantv2.ko $out/lib/modules/${kernel.modDirVersion}/misc/ajantv2.ko
> -    install -D ajardma.ko $out/lib/modules/${kernel.modDirVersion}/misc/ajardma.ko
> -  '';
> +  installFlags = [
> +    "-C"
> +    "${KDIR}"
> +    "M=$(PWD)"
> +  ];

```suggestion
```
The way the upstream makefile configures the flags is okay.
