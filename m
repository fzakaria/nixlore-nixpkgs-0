From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 10:20:59 +0000
Message-ID: <543303.rc3673232366@nixpkgs.nixlore.dev>
In-Reply-To: <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3673232366
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +        {
> +          description = "bpfilter eBPF Kernel Firewall Daemon";
> +          after = [ "network-pre.target" ];
> +          wants = [ "network-pre.target" ];
> +          wantedBy = [
> +            "network-pre.target"
> +            "multi-user.target"
> +          ];

If you have a look at the unit ordering constraints for `firewall.service` in `services/networking/firewall-iptables.nix`, it seems to have a bunch constraints for shutdown and kernel module loading as well. Maybe some of it should be similar here?
