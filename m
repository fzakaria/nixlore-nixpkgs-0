From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord, discord-canary: screensharing no longer works on Niri
Date: Mon, 17 Aug 2026 13:10:06 +0000
Message-ID: <553442.c5316492681@nixpkgs.nixlore.dev>
In-Reply-To: <553442@nixpkgs.nixlore.dev>
References: <553442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553442#issuecomment-5316492681
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding the line `--prefix LD_LIBRARY_PATH : $out/opt/${binaryName} \` fixed it for me personally. I am unsure if `/run/opengl-driver/lib` is also required, at least personally I can get screensharing working without it, but it may be required for something else or on another setup.

What's your Wayland compositor? Some compositors, such as niri, doesn't support SHM screensharing, and Discord, after the new vulkan capture update, require proper GPU drivers setup in order for DMA-BUF screencasting, like I solved in #530836, so it may be needed in that case.
