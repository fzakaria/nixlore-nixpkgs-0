From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Sat, 14 Nov 2026 03:40:56 +0000
Message-ID: <579213.rc4571278881@nixpkgs.nixlore.dev>
In-Reply-To: <579213.rc4564644501@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev> <579213.rc4564644501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#discussion_r4571278881
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
> @@ -156,6 +155,7 @@ in
>              message = "VirtualBox KVM only supports standard NAT networking for VMs. Please turn off virtualisation.virtualbox.host.addNetworkInterface.";
>            }
>          ];
> +        virtualisation.virtualbox.host.enableHardening = lib.mkDefault false;

Added a note that the KVM build defaults to false; the global default stays true.
