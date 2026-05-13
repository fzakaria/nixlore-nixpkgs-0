From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: cannot use custom updater endpoints
Date: Wed, 13 May 2026 23:15:30 +0000
Message-ID: <519923.c4445910566@nixpkgs.nixlore.dev>
In-Reply-To: <519923@nixpkgs.nixlore.dev>
References: <519923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519923#issuecomment-4445910566
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clear up the timeline a bit: when #507728 was merged on 2026-04-24, only the non-stable Linux variants had moved to Discord’s new distro layout: PTB, Canary, and Development. Stable Linux was still using the old/legacy tarball layout at that point, and Darwin was still on the old path too

The PR that moved stable Linux (and all darwin variants) to the distro layout was #515876, merged on 2026-05-13

That said, after looking into this more

The issue seems to be that Discord’s Linux native updater assumes the app is running from Discord’s own `app-<version>` directory layout. We install/run Discord from the nix store instead, so `paths.getRootPath()` ends up null and Discord’s native updater never initializes. When that happens, Discord falls back to the legacy module updater
