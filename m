From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression in 26.05: Serious visual corruption in multiple apps (Intel Sandy Bridge integrated GPU)
Date: Sun, 07 Jun 2026 15:58:55 +0000
Message-ID: <528561.c4643179583@nixpkgs.nixlore.dev>
In-Reply-To: <528561@nixpkgs.nixlore.dev>
References: <528561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528561#issuecomment-4643179583
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the source of the problem, I think we can rule out:
- **Specific applications** (since it happens to too many)
- **Wayland** (since it happens to you on X11)
- **Terminal display** (since it also happens to GUI apps)
- **Electron** (since it also happens to kitty)
- **kernel** (since you said you tried several ones)

Probably not responsible:
- **Fonts or text encoding** (tentative judgment based on the fact that the visual corruption in the terminal includes black and white bars filling the whole terminal, and not just weird glyphs on the lines with text)

Which leaves:
- **Window manager / compositor** (which one do you use? I'm on Sway, which is i3 for Wayland, so if you are using i3 it might be related?)
- **Mesa / OpenGl / Vulkan** (should we @ one of the maintainers to ask?)
- **iGPU drivers**
- Something else I didn't think of?

Common points thus far:
- **Exact same iGPU**
- **NixOS 26.05** (did the problem also started to happen to you only after switching from 25.11 to 26.05?)
- **kitty** (do you also have visual distorsions in other apps or only kitty?)
