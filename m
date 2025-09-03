From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: remove old devicetree files
Date: Wed, 03 Sep 2025 00:01:18 +0000
Message-ID: <439585.rc2317445655@nixpkgs.nixlore.dev>
In-Reply-To: <439585.patch.683d9e3b543f@nixpkgs.nixlore.dev>
References: <439585@nixpkgs.nixlore.dev> <439585.patch.683d9e3b543f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439585#discussion_r2317445655
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -258,6 +258,7 @@ def remove_old_entries(gens: list[SystemIdentifier]) -> None:
>          bootspec = get_bootspec(gen.profile, gen.generation)
>          known_paths.append(copy_from_file(bootspec.kernel, True).name)
>          known_paths.append(copy_from_file(bootspec.initrd, True).name)
> +        known_paths.append(copy_from_file(bootspec.devicetree) if bootspec.devicetree is not None else None)

```suggestion
        if bootspec.devicetree is not None:
            known_paths.append(copy_from_file(bootspec.devicetree, True).name)
```
