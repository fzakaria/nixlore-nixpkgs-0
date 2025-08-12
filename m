From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Tue, 12 Aug 2025 21:43:58 +0000
Message-ID: <433154.c3181127054@nixpkgs.nixlore.dev>
In-Reply-To: <433154@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#issuecomment-3181127054
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing the reason most of this couldn't be handled by initrd-systemd directly is because doing so would require a new initrd every generation?

If that's the case, what would be the actual requirements for systemd to load? I'm fairly certain it refuses to boot without `/usr/bin/env`, but it seems perfectly fine without `/bin/sh`, and that should be safe to generate with systemd-tmpfiles. tmpfiles also supports being given literal text to write directly to a target file, which could potentially work for modprobe and the firmware if they aren't needed immediately when switching root.
