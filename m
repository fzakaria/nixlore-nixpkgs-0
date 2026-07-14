From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_test: Remove hostCpuOnly flag
Date: Tue, 14 Jul 2026 14:04:13 +0000
Message-ID: <541354.rc3579662411@nixpkgs.nixlore.dev>
In-Reply-To: <541354.patch.02b0484ccce6@nixpkgs.nixlore.dev>
References: <541354@nixpkgs.nixlore.dev> <541354.patch.02b0484ccce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541354#discussion_r3579662411
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/multi-arch-test.nix b/nixos/tests/nixos-test-driver/multi-arch-test.nix
> @@ -0,0 +1,57 @@
> [...]
> +    networking.dhcpcd.enable = false;
> +
> +    # fix the network-online target, otherwise it doesn't work
> +    # properly as a synchronization mechanism.
> +    systemd.targets.network-online = {
> +      wants = [ "network-addresses-eth1.service" ];
> +      after = [ "network-addresses-eth1.service" ];
> +    };

I do wonder if we should just do networkd here and set `wait-online.anyInterface = true;`.
