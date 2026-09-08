From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: Add ConditionPathExists to autoscrub
Date: Tue, 08 Sep 2026 14:00:39 +0000
Message-ID: <557282.c5586345156@nixpkgs.nixlore.dev>
In-Reply-To: <557282@nixpkgs.nixlore.dev>
References: <557282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557282#issuecomment-5586345156
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Conversely, we can also not use RequiresMountFor because the parameter might be a block device, which is not a mount point either.

I dont think that this is correct, since the [systemd docs](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#RequiresMountsFor=) do not mention anything about the path having to be  a mount point, and in #559627 I implemented such a setup without having issues when referencing device files.

It does not handle the mounting of filesystems when scrubbing devices directly, but `ConditionPathExists` would also not prevent the scrub from starting in this case, unless I am missing something?
