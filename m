From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: update via Varlink instead of parsing bootctl status
Date: Wed, 01 Jul 2026 11:52:29 +0000
Message-ID: <537350.rc3505623098@nixpkgs.nixlore.dev>
In-Reply-To: <537350.rc3505565485@nixpkgs.nixlore.dev>
References: <537350@nixpkgs.nixlore.dev> <537350.rc3505565485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537350#discussion_r3505623098
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -243,6 +243,38 @@ def run(
> [...]
> +    # SYSTEMD_ESP_PATH/SYSTEMD_XBOOTLDR_PATH, and is unavailable inside
> +    # nixos-enter anyway.
> +    env = os.environ | {
> +        "SYSTEMD_VARLINK_LISTEN": "-",
> +        "SYSTEMD_ESP_PATH": str(EFI_SYS_MOUNT_POINT),
> +    }
> +    if BOOT_MOUNT_POINT != EFI_SYS_MOUNT_POINT:
> +        env["SYSTEMD_XBOOTLDR_PATH"] = str(BOOT_MOUNT_POINT)

Ah ok that's unfortunate. Probably worth filing an issue upstream, especially given that means we wouldn't be able to do this for actual socket activation
