From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Sun, 12 Oct 2025 19:59:56 +0000
Message-ID: <446563.rc2424870050@nixpkgs.nixlore.dev>
In-Reply-To: <446563.patch.a7bcf3552dc2@nixpkgs.nixlore.dev>
References: <446563@nixpkgs.nixlore.dev> <446563.patch.a7bcf3552dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563#discussion_r2424870050
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -465,6 +467,13 @@ sub addEntry {
>  
>      my $kernel = copyToKernelsDir(Cwd::abs_path("$path/kernel"));
>      my $initrd = copyToKernelsDir(Cwd::abs_path("$path/initrd"));
> +    my $json_text = read_file("$path/boot.json");

If we are already consuming the bootspec file here, it would also make sense to pull the kernel and initrd from here
