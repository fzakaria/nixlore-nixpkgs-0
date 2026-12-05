From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 26.11 Upgrade destroyed my system (GRUB error: symbol grub_memcpy not found)
Date: Sat, 05 Dec 2026 00:28:26 +0000
Message-ID: <597629.c7428284775@nixpkgs.nixlore.dev>
In-Reply-To: <597629@nixpkgs.nixlore.dev>
References: <597629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597629#issuecomment-7428284775
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked issues are about the desktop session being restarted by nixos-rebuild switch when their configuration changes. This seem to happen since https://github.com/NixOS/nixpkgs/pull/507588.

To fix this issue, we have to make sure that nixos-rebuild switch can run until it is finished and never be killed while updating grub.

I think running it insite `screen` or `tmux` in detached mode would solve it. The shell stays running even when i log out of the desktop session. Not sure what happens when X11 or Wayland crash.

We could also configure NixOS so that nixos-rebuild is never killed by OOM.

This is really critical for user experience. I think nixos-rebuild breaking the bootloader is the worst that can happen. Users switch distros because of such issues.
