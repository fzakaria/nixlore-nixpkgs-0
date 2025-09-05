From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archipelago: The Wind Waker Client can't find Dolphin Emulator
Date: Fri, 05 Sep 2025 20:04:22 +0000
Message-ID: <440284.c3259604971@nixpkgs.nixlore.dev>
In-Reply-To: <440284@nixpkgs.nixlore.dev>
References: <440284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440284#issuecomment-3259604971
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the version with wrapper should still be called `dolphin-emu`, while the unwrapped executable is called `.dolphin-emu-wrapped`. It's confusing, but you should always be using `dolphin-emu`.

@pyrox0 Yes but what matters here is the name of the unwrapped executable, not the wrapper. If you do `nix run nixpkgs#dolphin-emu` and then `cat "/proc/$(pgrep dolphin)/comm"` (which is the same file `dolphin-memory-engine` checks) then you'll see the output is `.dolphin-emu-wr` and so the process isn't found by `dolphin-memory-engine`.

However, this isn't relevant to the issue since I'm just trying to get the Flatpak version of Dolphin working which doesn't have this issue and is able to have its memory read without `CAP_SYS_PTRACE`. The issue here is the environment the Archipelago AppImage is executed in won't allow The Wind Waker Client to find Flatpak Dolphin Emulator.
