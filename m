From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/image/repart: nondeterminstic 2/5 of the time
Date: Wed, 08 Jul 2026 23:11:40 +0000
Message-ID: <537940.c4920005896@nixpkgs.nixlore.dev>
In-Reply-To: <537940@nixpkgs.nixlore.dev>
References: <537940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537940#issuecomment-4920005896
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, the issue appears to just be the readdir order thing, and the author of the systemd PR also posted an mtools patch: https://lists.gnu.org/archive/html/info-mtools/2026-06/msg00000.html I'm tempted to say we should fetchpatch the systemd fix into our systemd package, since we *know* that one's been merged. The mtools patch is definitely the preferable level to fix this at, so I would be fine with using that patch in nixpkgs instead, but I prefer the systemd patch because we don't *know* the mtools one is going to make it into a release, and I don't want to put us in a position where we're maintaining that patch forever.
