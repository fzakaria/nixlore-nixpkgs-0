From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: 11.1.0 -> 11.1.1; add sdl3 to wrapper
Date: Wed, 07 Oct 2026 07:06:13 +0000
Message-ID: <568055.c6032826062@nixpkgs.nixlore.dev>
In-Reply-To: <568055@nixpkgs.nixlore.dev>
References: <568055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568055#issuecomment-6032826062
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 11.1.1 bump itself has landed in the meantime through #569178 (and #569584 for 26.05), so merged onto current master this PR would now only drop `vulkan-headers` and add `sdl3` to the wrapper.

Two small things before it goes in:

- With the fix itself already in, `1.severity: security` no longer fits here. And is the remaining change meant for 26.05 too? If not, `backport release-26.05` could come off as well.
- 11.1.x doesn't have the "Use system installation of SDL" toggle yet (PrismLauncher/PrismLauncher#5889 is on the 12.0.0 milestone), while `sdl3` adds about 150 MiB to the closure through `zenity` wherever nothing else already pulls it in (numbers in my review above). Would it make sense to add it together with 12.0 instead?

Disclosure: drafted with help from Claude Code (Claude Opus 5.5).
