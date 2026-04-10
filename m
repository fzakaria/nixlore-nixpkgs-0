From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Enable systemd stage 1 by default
Date: Fri, 10 Apr 2026 19:04:15 +0000
Message-ID: <435781.rc3066235972@nixpkgs.nixlore.dev>
In-Reply-To: <435781.patch.5620d245adf0@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev> <435781.patch.5620d245adf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781#discussion_r3066235972
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
> @@ -149,6 +149,10 @@ The first steps to all these are the same:
>      `NIXOS_LUSTRATE`:
>      :::
>  
> +    ::: {.warning}
> +    The lustrate process will not work if the [](#opt-boot.initrd.systemd.enable) option is set to `true`, which is now the default. Setting this to `false` is deprecated and scheduled for removal in NixOS 26.11, along with `NIXOS_LUSTRATE`. Other installation methods, such as the one outlined above, or installing from [kexec](#sec-booting-via-kexec), are recommended instead.

unfortunately kexec doesnt work if the image physically cant fit into ram

NIXOS_LUSTRATE was the only way i found to get a nixos installed onto smaller OCI nodes with 1 gb of ram.


tbf theres an alternative of booting into smaller kexec image like alpine and repartitioning the drive to fit the nixos installer, but that requires a ton of manual effort for every deployed VM, and NIXOS_LUSTRATE was the only solution that just worked over ssh.

I dont think this feature should be dropped unless a viable alternative is presented.
