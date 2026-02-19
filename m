From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.9 -> 2.5.19
Date: Thu, 19 Feb 2026 14:41:54 +0000
Message-ID: <435641.c3927723403@nixpkgs.nixlore.dev>
In-Reply-To: <435641@nixpkgs.nixlore.dev>
References: <435641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435641#issuecomment-3927723403
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if upstream is going to EOL 2.4 in a couple of months, it is still likely that backports for security issues will be maintained by FreePG and distro maintainers for some time to come. This should give us some time to figure out when to switch to a newer branch, and understand the implications of a switch.

Rushing out 2.5 as the default for 26.05 does not seem like a good idea imho. My main concerns are:

- The GnuPG specific LibrePGP PQC implementation is currently not compatible with the OpenPGP PQC standard.
- 2.5 point releases can contain significant changes, not just bugfixes and security updates.
- The higher rate of change could turn it into a moving target, increasing maintenance overhead.

Other distributions like [Arch Linux](https://gitlab.archlinux.org/archlinux/packaging/packages/gnupg/-/issues/8#note_331081), [Fedora](https://lwn.net/Articles/1055053/) and probably Debian are also staying with 2.4 for the time being.

I don't mind a separate non-default `gnupg25` or `gnupg_unstable` package in Nixpkgs, but this would of course increase maintenance overhead.
