From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sun, 24 May 2026 19:00:37 +0000
Message-ID: <523349.c4529682079@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4529682079
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add small correction to @ElvishJerricco comment, `umount` actually does try to call "umount helpers" similarly to `mount`'s "mount helpers".

It didn't feel like a solution to me as we would need one `umount` helper for each filesystem types, and those would need to be SUID or be shims calling `/run/wrappers/bin/fusermount -s`.

Maybe it's not actually that bad, I let you judge.

EDIT: @LordGrimmauld that answers your question about the symmetry of mount/umount.
