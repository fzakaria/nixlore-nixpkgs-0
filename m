From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: implement boot.loader.systemd-boot.relaxEspChecks
Date: Tue, 18 Aug 2026 19:36:08 +0000
Message-ID: <554031.rc3807318203@nixpkgs.nixlore.dev>
In-Reply-To: <554031.patch.a7f633a385e2@nixpkgs.nixlore.dev>
References: <554031@nixpkgs.nixlore.dev> <554031.patch.a7f633a385e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554031#discussion_r3807318203
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -502,6 +503,9 @@ def install_bootloader(args: argparse.Namespace) -> None:
>          bootctl_flags.append("--graceful")
>  
>      if os.getenv("NIXOS_INSTALL_BOOTLOADER") == "1":
> +
> +        os.environ["SYSTEMD_RELAX_ESP_CHECKS"] = SYSTEMD_RELAX_ESP_CHECKS

Is this not also needed for the update case?
