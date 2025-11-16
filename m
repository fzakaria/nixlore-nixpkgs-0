From: "clotodex" <clotodex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: Failed to install bootloader if /boot/loader/random-seed does not exist
Date: Sun, 16 Nov 2025 11:40:33 +0000
Message-ID: <461676.c3538598781@nixpkgs.nixlore.dev>
In-Reply-To: <461676@nixpkgs.nixlore.dev>
References: <461676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461676#issuecomment-3538598781
X-GitHub-Login: clotodex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am facing the same issue as @pjjonas 
Also tracked it back to this fix in upstream systemd https://github.com/systemd/systemd/pull/39715 (fyi @mradalbert )
Found through this discussion https://discourse.nixos.org/t/my-nixos-rebuild-switch-doesnt-work/72055
How can I track when that change makes it in nixpkgs/nixos?

EDIT: my failure seems to be correlated to hibernation and systemd drifting from the efivar state. A full reboot fixed this issue - until the next hibernation.

EDIT2: this could be caused by a systemd crash. Checking dmesg after running in this issue again, it seems like my systemd coredumped and relaunched when I continued from hibernation. Will check this again on the next failure.
