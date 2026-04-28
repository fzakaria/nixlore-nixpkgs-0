From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Reinstate boot counting
Date: Tue, 28 Apr 2026 22:37:09 +0000
Message-ID: <447173.rc3157627665@nixpkgs.nixlore.dev>
In-Reply-To: <447173.rc3156039684@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev> <447173.rc3156039684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173#discussion_r3157627665
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -211,19 +315,40 @@ def write_entry(
> [...]
> -        specialisation=" (%s)" % specialisation if specialisation else "",
> +    kernel_params = "init=%s " % bootspec.init
> +
> +    kernel_params = kernel_params + " ".join(bootspec.kernelParams)
> +    build_time = int(system_dir(profile, generation, specialisation).stat().st_ctime)
> +    build_date = datetime.datetime.fromtimestamp(build_time).strftime("%F")
> +
> +    counters = f"+{BOOT_COUNTING_TRIES}" if BOOT_COUNTING else ""

Done
