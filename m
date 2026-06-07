From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression in 26.05: Serious visual corruption in multiple apps (Intel Sandy Bridge integrated GPU)
Date: Sun, 07 Jun 2026 19:42:59 +0000
Message-ID: <528561.c4643802247@nixpkgs.nixlore.dev>
In-Reply-To: <528561@nixpkgs.nixlore.dev>
References: <528561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528561#issuecomment-4643802247
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it looks like the new mesa is already shipped in 26.05 !

I just did an upgrade and it seems to have fixed the problem for me:
- kitty runs fastfetch fine
- the GUI apps (VS Code, Delta Chat, FreeTube) are also fine now
- `glxinfo -B` reports `Mesa 26.1.2`

🥳 🥳 🥳


**Edit**: According to `nvd diff`, the only packages that have changed between my previous broken 26.05 generation and the new fixed one are:
- kdegraphics-mobipocket
- libinput
- mesa
- nixos-system-nixos
- xorg-server
- zsh

So it strongly suggests that the mesa update is the one that fixed the issue.
