From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: Add patch to fix on big-endian, mark broken on non-Linux big-endian
Date: Sat, 25 Oct 2025 20:41:06 +0000
Message-ID: <455168.c3447756406@nixpkgs.nixlore.dev>
In-Reply-To: <455168@nixpkgs.nixlore.dev>
References: <455168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455168#issuecomment-3447756406
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM but I'd need help from someone else to run `nixpkgs-review` on Linux for `glm` and a few dependent packages at least.

Most of the actual changes only affect big-endian systems, and `htonl(0xff770033)` on a little-endian host should just result in the original `0x330077ff` again, so there should be no change in functionality on any common platform from this.

Ran out of disk space trying to run a full `nixpkgs-review` on this, and I prolly won't have enough free space on my store drive to cover this anytime soon (>60GiB - *maybe* sounds right considering how many different corners are affected by this? or local evaluation is broken again. meh…).

Some spot tests on impacted derivations: `blender`, `gamescope`, `kicad-small`, `libreoffice-unwrapped`, `mir`, `mir_2_15`, `nixosTests.miriway`, `texliveMedium` and `texliveFull` all build fine.
