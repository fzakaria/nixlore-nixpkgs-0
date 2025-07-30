From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Wed, 30 Jul 2025 03:30:22 +0000
Message-ID: <429189.rc2241450163@nixpkgs.nixlore.dev>
In-Reply-To: <429189.patch.e71cdb2426f0@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev> <429189.patch.e71cdb2426f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#discussion_r2241450163
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/multi-os/qemu-vm.nix b/nixos/tests/nixos-test-driver/multi-os/qemu-vm.nix
> @@ -0,0 +1,352 @@
> [...]
> +      "-machine"
> +      "q35,accel=kvm"
> +      "-usb" "-device" "usb-kbd" "-device" "usb-tablet" "-device" "usb-tablet"
> +      "-cpu" "Penryn,kvm=on,vendor=GenuineIntel,+invtsc,vmware-cpuid-freq=on,+ssse3,+sse4.2,+popcnt,+avx,+aes,+xsave,+xsaveopt,check"
> +      "-device" "usb-ehci,id=ehci"
> +      "-device" "nec-usb-xhci,id=xhci"
> +      "-global" "nec-usb-xhci.msi=off"
> +      "-device" ''isa-applesmc,osk="ourhardworkbythesewordsguardedpleasedontsteal(c)AppleComputerInc"''

This string has, of course, been the subject of substantial legal dispute. I don’t know if there’s any consensus position on whether there is a problematic copyright or DMCA aspect to including it here. Psystar *did* lose their case, though.

(It’s only relevant for `x86_64-darwin` QEMU hacks, not `aarch64-darwin` using the Virtualization framework, so I think it probably isn’t relevant these days, but I figured we would require end users to supply this string as an assertion that they accept that it’s their responsibility to comply with the EULA.)
