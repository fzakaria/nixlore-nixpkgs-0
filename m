From: "2gibbert" <2gibbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.drag: 0-unstable-2026-09-08 -> 0-unstable-2026-11-17
Date: Thu, 19 Nov 2026 20:14:48 +0000
Message-ID: <590312.r5982583945@nixpkgs.nixlore.dev>
In-Reply-To: <590312@nixpkgs.nixlore.dev>
References: <590312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590312#pullrequestreview-5982583945
X-GitHub-Login: 2gibbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails when invoking drag with **selected** files (not hovering over a single item). Yazi says `ripdrag` exited with error code 1.

I tested with yazi 26.9.1 & ripdrag 0.4.13 (both from `nixos-unstable`), tho it's still failing on the latest git version of Yazi. BUT it works with yazi 26.5.6 (from `nixos-26.05`).

I'm not sure when Yazi's plugin API changed to make `tab::Selected` return `Urls` instead of `Files`, as claimed by this [drag.yazi PR #7](https://github.com/Joao-Queiroga/drag.yazi/pull/7).

Maybe they just updated to use an **older** API ???

**Update:**

Supposedly the need for `.url` was added since yazi 26.8.15 ([drag.yazi PR #6](https://github.com/Joao-Queiroga/drag.yazi/pull/6)).

- Yazi 26.5.6 (Nixpkgs 2026-05-05):
	- drag.yazi 3dff129c (0-unstable-2026-02-21): works
	- drag.yazi 5f6b2842 (0-unstable-2026-09-08) (adds `.url`): fails
	- drag.yazi 94de0735 (0-unstable-2026-11-17) (removes `.url`): works
- yazi 26.9.1 (Nixpkgs unstable):
	- drag.yazi 3dff129c (0-unstable-2026-02-21): fails
	- drag.yazi 5f6b2842 (0-unstable-2026-09-08) (adds `.url`): works
	- drag.yazi 94de0735 (0-unstable-2026-11-17) (removes `.url`): fails
- yazi git (d5e4beb):
	- drag.yazi 3dff129c (0-unstable-2026-02-21): fails
	- drag.yazi 5f6b2842 (0-unstable-2026-09-08) (adds `.url`): works
	- drag.yazi 94de0735 (0-unstable-2026-11-17) (removes `.url`): fails

Sorry for lengthy comment, but this was a bit confusing for me and I wanted to test just to make sure. Basically I think that the latest change they added in drag.yazi is just weird and isn't compatible with any Yazi version from 26.8.15 or later. The package version in nixos-26.05 is already working with Yazi from that nixpkgs version. This will break for nixos-unstable and later versions.
