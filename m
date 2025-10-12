From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Sun, 12 Oct 2025 21:16:11 +0000
Message-ID: <446563.rc2424908162@nixpkgs.nixlore.dev>
In-Reply-To: <446563.rc2424870050@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev> <446563.rc2424870050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#discussion_r2424908162
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -465,6 +467,13 @@ sub addEntry {
>  
>      my $kernel = copyToKernelsDir(Cwd::abs_path("$path/kernel"));
>      my $initrd = copyToKernelsDir(Cwd::abs_path("$path/initrd"));
> +    my $json_text = read_file("$path/boot.json");

You remind me, i think it is more appropriate we use bootspec "org.nixos.boot" instead of "org.nixos.device-tree" here, as it allows us to include more information (e.g. kernel initrd) in it.
However, this won’t be an easy migration. We still need backward compatibility for generations that currently place the kernel and initrd under $path, and we should warn users when we will drop the backward compatiblity. The same difficulty happen if we want migrate bootspec `"org.nixos.systemd-boot".devicetree` to `"org.nixos.boot".devicetree`.
