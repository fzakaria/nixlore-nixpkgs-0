From: "spinda" <spinda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Mon, 17 Nov 2025 20:08:46 +0000
Message-ID: <461884.c3543646595@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3543646595
X-GitHub-Login: spinda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional context for the Linux case: I'm running Nix on Ubuntu 24.04 LTS under x86_64, deploying to a Raspberry Pi 4B running NixOS 25.05 under aarch64. It turns out that my `qemu-aarch64` registration with binfmt_misc did not have the `P` flag enabled. By default, binfmt_misc passes just the fully-resolved path of the final aarch64 binary to execute to `qemu-aarch64`, ignoring the `argv[0]` set by Nixpkg's wrapper (irrespective of whether you're using `--inherit-argv0` or `--resolve-argv0`). With the `P` flag set, it passes in the specified `argv[0]` as an additional argument to `qemu-aarch64`, which recent versions of QEMU recognize and use it to set the `argv[0]` of the guest executable. Thus, setting the `P` flag fixed the problem for me.

I suspect something similar is happening with Rosetta. Note that Rosetta is being registered with the `P` flag disabled here:

https://github.com/NixOS/nixpkgs/blob/69aca22b7b7aa25a43ee1745ab1507840bad808f/nixos/modules/virtualisation/rosetta.nix#L79

Rosetta supports this flag as of macOS 14, as documented [here](https://developer.apple.com/documentation/virtualization/running-intel-binaries-in-linux-vms-with-rosetta#Mount-the-Shared-Directory-and-Register-Rosetta) on Apple's developer site.
