From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifstate: init at 2.0.0
Date: Thu, 21 Aug 2025 16:20:55 +0000
Message-ID: <431047.rc2291552413@nixpkgs.nixlore.dev>
In-Reply-To: <431047.rc2286549731@nixpkgs.nixlore.dev>
References: <431047@nixpkgs.nixlore.dev> <431047.rc2286549731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431047#discussion_r2291552413
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ifstate.nix b/nixos/modules/services/networking/ifstate.nix
> @@ -0,0 +1,306 @@
> [...]
> +          "systemd-modules-load.service"
> +        ];
> +        before = [
> +          "network.target"
> +          "network-online.target"
> +          "shutdown.target"
> +        ];
> +        conflicts = [ "shutdown.target" ];

Thanks for the hint, this actually solved problems in two VMs which were not reboot safe till now. I've copied it over. I've already copied these from systemd-networkd in the beginning, but I guess a lot changed in two years. (My VMs were initially reboot safe but stopped being at some point)

And also thx for hinting for active vs passive targets, I did not know that this was a thing til now.
