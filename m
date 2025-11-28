From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram-as-tmp: fix boot failure caused by e2fsprogs not available
Date: Fri, 28 Nov 2025 08:38:34 +0000
Message-ID: <465161.rc2570830987@nixpkgs.nixlore.dev>
In-Reply-To: <465161.patch.fb093b46b596@nixpkgs.nixlore.dev>
References: <465161@nixpkgs.nixlore.dev> <465161.patch.fb093b46b596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465161#discussion_r2570830987
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/zram-as-tmp.nix b/nixos/modules/system/boot/zram-as-tmp.nix

As a side note, according to https://github.com/systemd/zram-generator/blob/7855941d1a06257075e7f5a268b1f7bb702d5466/man/zram-generator.conf.md?plain=1#L107 the upstream is using `systemd-makefs`, which calls `mkfs.foo` for corresponding fs types (See `man 8 systemd-makefs@.service`). So setting boot.supportedFilesystems should be acceptable.
