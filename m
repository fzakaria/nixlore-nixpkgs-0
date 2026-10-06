From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: support container-only nspawn nixos tests on darwin
Date: Tue, 06 Oct 2026 19:04:19 +0000
Message-ID: <563416.rc4199360873@nixpkgs.nixlore.dev>
In-Reply-To: <563416.patch.d6c82714075f@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev> <563416.patch.d6c82714075f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416#discussion_r4199360873
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests.section.md b/nixos/doc/manual/development/running-nixos-tests.section.md
> @@ -28,8 +28,12 @@ These features are autodetected locally, but `apple-virt` is only autodetected s
>  Features of **remote builders** must additionally be configured manually on the client, e.g. on NixOS with [`nix.buildMachines.*.supportedFeatures`](https://search.nixos.org/options?show=nix.buildMachines.*.supportedFeatures&sort=alpha_asc&query=nix.buildMachines) or through general [Nix configuration](https://nixos.org/manual/nix/stable/advanced-topics/distributed-builds).
>  
>  If you run the tests on a **macOS** machine, you also need a "remote" builder for Linux; possibly a VM. [nix-darwin](https://daiderd.com/nix-darwin/) users may enable [`nix.linux-builder.enable`](https://daiderd.com/nix-darwin/manual/index.html#opt-nix.linux-builder.enable) to launch such a VM.
> +On macOS, container-only tests run `systemd-nspawn` inside a Linux QEMU virtual machine.
> +They require the `apple-virt` system feature but do not require the macOS builder to support `uid-range`.
> +Tests that use both containers and QEMU virtual machine nodes are not supported on macOS.
> +Supporting them would require nested QEMU virtual machines, which would be slow.

fwiw, I think that's fine. To my knowledge the only test doing this is the test to demonstrate that this actually works. I'd say we shouldn't bother with the extra maintenance-effort and only reconsider when we have at least 5 (that's an arbitrary threshold) of these tests _in nixpkgs_.
