From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Thu, 30 Jul 2026 16:54:18 +0000
Message-ID: <544193.rc3684647437@nixpkgs.nixlore.dev>
In-Reply-To: <544193.rc3684574679@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev> <544193.rc3684574679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#discussion_r3684647437
X-GitHub-Login: tfc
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

added a comment
