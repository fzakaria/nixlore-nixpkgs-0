From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Mon, 18 Aug 2025 22:54:48 +0000
Message-ID: <433154.c3198660800@nixpkgs.nixlore.dev>
In-Reply-To: <433154@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#issuecomment-3198660800
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing the reason most of this couldn't be handled by initrd-systemd directly is because doing so would require a new initrd every generation?

That's one of the reasons.
 
> If that's the case, what would be the actual requirements for systemd to load? I'm fairly certain it refuses to boot without `/usr/bin/env`, but it seems perfectly fine without `/bin/sh`

The hard hard requirements are (1) setting up `/run/current-system`, (2) setting up `/etc` and (3) setting up `/usr/bin/env`.

> that should be safe to generate with systemd-tmpfiles

We've had discussions about this in the community. The issue is that the `system()` call from libc relies on /bin/sh and this could be called by any binary very very early in the boot process. Indeed we had this in kbd which called `system()` in systemd-vconsole-setup.service. Now solved by https://github.com/NixOS/nixpkgs/pull/434001.  However, I haven't observed any more of these cases in my testing. I'm open to eventually do this, but for this PR I don't want to change the scope anymore.

> tmpfiles also supports being given literal text to write directly to a target file, which could potentially work for modprobe and the firmware if they aren't needed immediately when switching root.

Here again, timing is the issue. You want to set these variables very very early but also not too earyl in the initrd. You only want to set them to their stage 2 paths just right before switching root.
