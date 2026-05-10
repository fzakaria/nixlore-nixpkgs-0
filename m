From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux_7_0.nvidia_x11: Kernel drivers not present on latest (595.71.05)
Date: Sun, 10 May 2026 17:58:31 +0000
Message-ID: <518710.c4415957279@nixpkgs.nixlore.dev>
In-Reply-To: <518710@nixpkgs.nixlore.dev>
References: <518710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518710#issuecomment-4415957279
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before that version bump we merged #498612 which moves the kernel driver to its own derivation similar to `open`.

Building `linuxPackages_latest.nvidiaPackages.production.mod` produces a kernel module under the `drivers/video` path, so it looks like the driver doesn't put itself under `misc` anymore.

So it definitely is still building, but if you're manually adding the kernel package to the kernel modules instead of using the nixos options then you need to adjust your code.
