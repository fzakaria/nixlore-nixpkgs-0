From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_test: Remove hostCpuOnly flag
Date: Mon, 13 Jul 2026 19:49:26 +0000
Message-ID: <541354.rc3573681031@nixpkgs.nixlore.dev>
In-Reply-To: <541354.rc3573019760@nixpkgs.nixlore.dev>
References: <541354@nixpkgs.nixlore.dev> <541354.rc3573019760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541354#discussion_r3573681031
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/multi-arch-test.nix b/nixos/tests/nixos-test-driver/multi-arch-test.nix
> @@ -0,0 +1,57 @@
> [...]
> +    virtualisation.qemu.guestAgent.enable = false;
> +
> +    # the test is already very slow but we don't need DHCP anyway
> +    networking.dhcpcd.enable = false;
> +
> +    # fix the network-online target, otherwise it doesn't work
> +    # properly as a synchronization mechanism.
> +    systemd.targets.network-online = {

Context is this PR: https://github.com/NixOS/nixpkgs/pull/258680

i figured that this synchronization is not enough for this PR so i added the other dependency.
