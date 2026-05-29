From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "systemd: drop 0001-Start-device-units-for-uninitialised-encrypted-devic.patch"
Date: Fri, 29 May 2026 05:15:31 +0000
Message-ID: <525118.c4570882980@nixpkgs.nixlore.dev>
In-Reply-To: <525118@nixpkgs.nixlore.dev>
References: <525118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525118#issuecomment-4570882980
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason this is not upstream? If this is generally desirable behaviour, upstream might be receptive to it, and it might make more sense to get it into systemd proper, rather than shipping it only in the NixOS systemd. And if not, upstream might have a suggestion with how to accomplish the same goal differently.

It is my opinion that the patch *should* be upstream, and that systemd only ever had this udev rule to work around some rather clumsy behavior. The comment suggests that the device isn't ready because "we are probably still calling mke2fs or mkswap on it", but this is sort of a nonsense reason. For a systemd unit to be doing mkfs on the device, either it would have to depend on the device or it would have to be the one that did `cryptsetup open` in the first place. Well it can't be something that depends on the device, because the rule explicitly prevents that. So it would have to be the unit doing `cryptsetup open`, *but `systemd-cryptsetup` doesn't format devices*, so that's not really a good reason for this behavior either.

It doesn't really make sense, and it certainly violates the principle of least astonishment. It must exist because of some clumsy tooling that existed long ago that no one uses now, like something that does `cryptsetup open ... && mkfs...` not wanting to race with a mount unit but inexplicably not being ordered before said mount unit. It seems very unlikely to be relevant nowadays to me.

All that said, there are plenty of ways to work around it. @ipetkov, for one thing you can set `keyFile` to `"/foo:${device}";`, and that tells `systemd-cryptsetup-generator` to depend on a file that's on another device as the key file. It'll wait for `device` to appear, mount it privately, and use `/foo` on that file system as the key file. If that device is just `/dev/mapper/foo` from some other LUKS device, you get exactly the two stage behavior you want; first decrypt `/dev/mapper/foo`, then use a file on the contained file system to decrypt another drive.

So I agree that NixOS shouldn't be carrying this patch. It's easily worked around, and it's a way that NixOS's behavior inexplicably differs from other distros. But I *do* think this patch should be upstream.
