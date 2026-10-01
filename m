From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: 11.1.0 -> 11.1.1; add sdl3 to wrapper
Date: Thu, 01 Oct 2026 21:29:27 +0000
Message-ID: <568055.r5385779559@nixpkgs.nixlore.dev>
In-Reply-To: <568055@nixpkgs.nixlore.dev>
References: <568055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568055#pullrequestreview-5385779559
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `prismlauncher-unwrapped` and `prismlauncher` on x86_64-linux at 235b4b3; `prismlauncher --version` prints `PrismLauncher 11.1.1`.

Imported two small hand-made CurseForge zips, each into a scratch data dir:

| | 11.1.0 (nixos-unstable e158d9e) | this PR |
| --- | --- | --- |
| normal pack | – | imported; its override file lands in the instance and is listed in `flame/overrides.txt` |
| pack the new check is meant to reject | imported | refused: "The overrides has a path that leads to an arbitrary location (…)" |

- `vulkan-headers`: fine to drop. 11.1.x no longer uses them; 11.0.0's `QVulkanInstance` code in `HardwareInfo.cpp` is gone.
- `sdl3`: nothing in 11.1.x reads it yet. The "Use system installation of SDL" toggle is PrismLauncher/PrismLauncher#5889 on develop, and 11.1.1's startup log lists only GLFW and OpenAL under "Detected native libraries". So it's groundwork for 12.0 and harmless on 11.1.x.

One thing to be aware of: nixpkgs' `sdl3` hardcodes the path to `zenity` for SDL's zenity dialog backend, which pulls in `gtk4`, `libadwaita` and `gst-plugins-bad`. The wrapper's closure grows by 52 store paths, about 150 MiB (nvd: +150.5 MiB, 3.0 → 3.2 GiB). On a Plasma 6 system that's already there (`plasma-desktop` → `sdl2-compat` → `sdl3`); elsewhere it's new. Not a blocker for the security fix, just flagging it since it also goes into the 26.05 backport.

Disclosure: tested and drafted with help from Claude Code (Claude Opus 5.5).

Reviewed-by: ferris-qq <ferris-qq@users.noreply.github.com>
