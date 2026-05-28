From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "systemd: drop 0001-Start-device-units-for-uninitialised-encrypted-devic.patch"
Date: Thu, 28 May 2026 07:56:42 +0000
Message-ID: <525118.c4561899351@nixpkgs.nixlore.dev>
In-Reply-To: <525118@nixpkgs.nixlore.dev>
References: <525118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525118#issuecomment-4561899351
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to fix this by:

Before doing anything I suggest you to enroll a password into a new keyslot of all of your LUKS volumes that you can use to recover via `systemd-cryptenroll`.

(1) On a booted system write they keyfile to a backup location on your rootfs (something like `cat /dev/mapper/cryptkey > /backup.key`.
(2) Either put an fs on /dev/mapper/cryptkey via `mkfs.ext4 /dev/mapper/cryptkey` and copy the keyfile to this new fs (`cp /backup.key /dev/mapper/cryptkey/key`) OR just leave the key on your rootfs and add a password via systemd-cryptenroll to your root volume.
(3) Adjust your config to either pick up the key from they newly formatted /dev/mapper/cryptkey (`initrd.luks.devices.swap.keyFile = "/dev/mapper/cryptkey/key"`) or directly from the rootfs (e.g. `swap.keyFile = "/sysroot/backup.key"`)

Re-adding this patch doesn't make sense as this is not a particularly useful use-case and violates our patch policy. The "normal" way (for which we also have a test) to unlock something like a swap partition without typing multiple passwords or relying on password re-use by systemd-cryptsetup is to store keyfiles on your rootfs. There is no need to go via this indirection of a separate LUKS volume just for the key. What you're doing wouldn't have worked on any other distro. 

Additionally, re-adding this patch would only land in unstable in around a month as that's our typical staging cycle right now.
