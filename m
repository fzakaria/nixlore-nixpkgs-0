From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archipelago: The Wind Waker Client can't find Dolphin Emulator
Date: Fri, 05 Sep 2025 02:31:30 +0000
Message-ID: <440284.c3256865763@nixpkgs.nixlore.dev>
In-Reply-To: <440284@nixpkgs.nixlore.dev>
References: <440284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440284#issuecomment-3256865763
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have you tried with non-flatpak dolphin

Yes, Dolphin Emulator from nixpkgs does not work at all for other reasons:
* The Wind Waker Client uses `dolphin-memory-engine` to read/write the memory of Dolphin and it looks for specifically a process where the executable's name is `dolphin-emu`, `dolphin-emu-qt2`, or `dolphin-emu-wx`. Since Dolphin on nixpkgs is wrapped the executable ends up being `.dolphin-emu-wr` so it is not found.
* Even if you get around the above issue it seems that the process trying to read from Dolphin (Archipelago in this case) needs to have `CAP_SYS_PTRACE`. The Flatpak version does not seem to have this restriction.
