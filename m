From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Thu, 30 Jul 2026 16:43:52 +0000
Message-ID: <544193.rc3684574679@nixpkgs.nixlore.dev>
In-Reply-To: <544193.patch.c08c053f2691@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev> <544193.patch.c08c053f2691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#discussion_r3684574679
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/nix-builder-vz-vm.nix b/nixos/modules/profiles/nix-builder-vz-vm.nix
> @@ -0,0 +1,88 @@
> [...]
> +      '';
> +    };
> +
> +    # The dependency belongs on the per-connection service, not on the socket.
> +    systemd.services."sshd-vsock@" = {
> +      overrideStrategy = "asDropin";
> +      requires = [ "copy-builder-keys.service" ];
> +      wants = [ "network-online.target" ];

What is the point of the network-online.target?
