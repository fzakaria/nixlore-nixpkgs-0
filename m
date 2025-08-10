From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build scripts_gdb
Date: Sun, 10 Aug 2025 08:15:21 +0000
Message-ID: <432405.rc2265171490@nixpkgs.nixlore.dev>
In-Reply-To: <432405.patch.c08ce34a7af8@nixpkgs.nixlore.dev>
References: <432405@nixpkgs.nixlore.dev> <432405.patch.c08ce34a7af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432405#discussion_r2265171490
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -432,6 +433,12 @@ lib.makeOverridable (
>          postInstall = optionalString isModular ''
>            mkdir -p $dev
>            cp vmlinux $dev/
> +
> +          mkdir -p $dev/lib/modules/${modDirVersion}/build/scripts/gdb
> +          cp -r ../scripts/gdb/* $dev/lib/modules/${modDirVersion}/build/scripts/gdb
> +          cp scripts/gdb/linux/constants.py $dev/lib/modules/${modDirVersion}/build/scripts/gdb/linux
> +          cp scripts/gdb/linux/.*.cmd $dev/lib/modules/${modDirVersion}/build/scripts/gdb/linux

`cp -L` wouldn't work to do the whole thing in one go, would it?
