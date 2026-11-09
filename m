From: "jlamur" <jlamur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-verity-store: default erofs block size to 4096
Date: Mon, 09 Nov 2026 18:14:43 +0000
Message-ID: <584122.c6747811441@nixpkgs.nixlore.dev>
In-Reply-To: <584122@nixpkgs.nixlore.dev>
References: <584122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584122#issuecomment-6747811441
X-GitHub-Login: jlamur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix is probably a bit fragile but it works, I'm unsure about the side effects of setting that.

AFAIU, the bug is actually in `util-linux` that does not handle erofs at 512 sector size (cf. https://github.com/util-linux/util-linux/pull/4697).
It probably means that all the erofs created with systemd-repart > 260.5 will fail to be reported correctly by udev.

Another fix is probably to include the patch in `util-linux` while we wait for a `util-linux` release.

Edit:
I rebuilt with the patch in `util-linux` (that's a mass rebuild), and I can confirm that it works.
