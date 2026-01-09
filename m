From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Fri, 09 Jan 2026 09:20:04 +0000
Message-ID: <470248.rc2675436788@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.4bd5482aa60b@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.4bd5482aa60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2675436788
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -67,10 +61,10 @@ let
> [...]
>        );
> -      udevRules = forEach interfacesNumbered (
> -        { fst, snd }:
> +      udevRules = forEach interfaces (
> +        interface:
>          # MAC Addresses for QEMU network devices are lowercase, and udev string comparison is case-sensitive.
> -        ''SUBSYSTEM=="net",ACTION=="add",ATTR{address}=="${toLower (qemu-common.qemuNicMac fst.vlan config.virtualisation.test.nodeNumber)}",NAME="${fst.name}"''
> +        ''SUBSYSTEM=="net",ACTION=="add",ATTR{address}=="${toLower (qemu-common.qemuNicMac interface.vlan config.virtualisation.test.nodeNumber)}",NAME="${interface.name}"''

note-to-self: this could be a `systemd.link` file instead
