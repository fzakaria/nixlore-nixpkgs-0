From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sun, 24 May 2026 18:58:32 +0000
Message-ID: <523349.c4529677934@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4529677934
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco thanks for the extra explanations! `mount`/`umount` being asymmetrical in terms of whether they call to fuse is unfortunate, and really unintuitive, i didn't know about that detail. Would making suid-less `umount` calling to `fusermount3 -u` (and thus making the two similar) be a viable (upstream at util-linux) fix? I don't see the value in creating mounts with an unprivileged `mount` you can't unmount without privileged `umount`....
