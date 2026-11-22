From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] linuxPackages.nvidiaPackages.production: 595.71.05 -> 595.112.07
Date: Sun, 22 Nov 2026 17:03:50 +0000
Message-ID: <591719.c7082549630@nixpkgs.nixlore.dev>
In-Reply-To: <591719@nixpkgs.nixlore.dev>
References: <591719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591719#issuecomment-7082549630
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we should have a better strategy than freezing packages because we're scared of breaking changes
>
> As far as I understood @Kiskae in the past about this issue, this can be fixed _if_ we find a way to do late activation for the userland driver version changes, i.e., only after a reboot. Otherwise the kernel driver version will be incompatible with the userland driver version until reboot.

My idea would be to add an indirection like this:

- `/run/opengl-driver/lib/...` > `/run/nvidia-driver/current/lib/...`
- `/run/nvidia-driver/current` -> `/run/nvidia-driver/<version>`
  - updated with tmpfiles/udev
- `/run/nvidia-driver/<version>` -> `/nix/store` (current driver)
  - updated with nixos-rebuild

The second symlink is managed through a boot-time tmpfile and perhaps udev activation based on the kernel module, while nixos-rebuild changes only the specific fixed version.
This would allow us to support updating the nvidia driver for a next boot while keeping the current driver functional.

Alerting people that they need to reboot to resolve potential CVEs is a separate issue.
