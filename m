From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.*: Switch to current Mir
Date: Mon, 23 Nov 2026 21:19:23 +0000
Message-ID: <441580.c7114304868@nixpkgs.nixlore.dev>
In-Reply-To: <441580@nixpkgs.nixlore.dev>
References: <441580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441580#issuecomment-7114304868
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After another recent attempt at this, I figured I'd poke upstream about what could be causing this. The answer was basically that we're doing something that is not expected to work: running Lomiri without hardware-accelerated graphics in a VM.

The upstream-endorsed tool for running Ubuntu Touch in a VM, [`ubports-pdk`](https://github.com/ubports/ubports-pdk), sets up graphics accel via OpenGL in its QEMU call: `-device virtio-gpu-gl-pci -vga none`. If I replicate that in a VM test and build `.driverInteractive`, I *do* get working graphics again. Seems like the test driver is very unhappy with that arrangement though, as some functions called in the test scripts no longer work, and I'm not sure if we have a way of requiring OpenGL to be available for headless VM tests?
