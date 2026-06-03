From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/boot: system no longer boots with systemd stage 1
Date: Wed, 03 Jun 2026 10:18:12 +0000
Message-ID: <527478.c4611298271@nixpkgs.nixlore.dev>
In-Reply-To: <527478@nixpkgs.nixlore.dev>
References: <527478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527478#issuecomment-4611298271
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, you need to order the zfs import service after the device is decrypted. The correct thing to do would be `boot.initrd.systemd.services.zfs-import-rpool.after = [ "dev-mapper-cryptkey.device" ];`, but unfortunately that can't work thanks to https://github.com/NixOS/nixpkgs/pull/525118. So you'll have to settle for `boot.initrd.systemd.services.zfs-import-rpool.after = [ "cryptsetup.target" ];` (which will work in this case because you just need the cryptsetup service to be done, you don't need the actual device unit to be active).

That's specific to your situation though. I think this is something that NixOS can't create a generally correct solution for. The fact that LUKS was decrypted before ZFS was unlocked in scripted stage 1 is not a behavior that makes sense for us to carry over to systemd stage 1. Arbitrarily complex dependencies in either direction between pools and LUKS devices are entirely valid, and weren't representable with scripted stage 1 like they are with systemd stage 1.
