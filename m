From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdadm: 4.3 -> 4.4
Date: Tue, 30 Sep 2025 22:40:45 +0000
Message-ID: <438382.rc2392987017@nixpkgs.nixlore.dev>
In-Reply-To: <438382.patch.9ba559c8d90a@nixpkgs.nixlore.dev>
References: <438382@nixpkgs.nixlore.dev> <438382.patch.9ba559c8d90a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438382#discussion_r2392987017
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -1451,9 +1451,9 @@ in
>            "cat /proc/partitions >&2",
>            "udevadm control --stop-exec-queue",
>            "mdadm --create --force /dev/md0 --metadata 1.2 --level=raid1 "
> -          + "--raid-devices=2 /dev/vda5 /dev/vda6",
> +          + "--raid-devices=2 --bitmap=internal /dev/vda5 /dev/vda6",
>            "mdadm --create --force /dev/md1 --metadata 1.2 --level=raid1 "
> -          + "--raid-devices=2 /dev/vda7 /dev/vda8",
> +          + "--raid-devices=2  --bitmap=internal /dev/vda7 /dev/vda8",

```suggestion
          + "--raid-devices=2 --bitmap=internal /dev/vda7 /dev/vda8",
```
