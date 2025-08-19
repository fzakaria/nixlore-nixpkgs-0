From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifstate: init at 2.0.0
Date: Tue, 19 Aug 2025 22:56:45 +0000
Message-ID: <431047.rc2286549731@nixpkgs.nixlore.dev>
In-Reply-To: <431047.patch.8d8c9633bf0a@nixpkgs.nixlore.dev>
References: <431047@nixpkgs.nixlore.dev> <431047.patch.8d8c9633bf0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431047#discussion_r2286549731
X-GitHub-Login: ElvishJerricco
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

These should probably be made to match [what `systemd-networkd` does](https://github.com/systemd/systemd/blob/main/units/systemd-networkd.service.in), including its `WantedBy` in its `[Install]` section. See `systemd.special(7)` for explanations of `network-online.target` and `network.target` and how one is "active" and the other is "passive".

`network-online.target` is a little tricky though; `systemd-networkd` implements it by not delaying `network.target` for IPs to be acquired, and having a separate service to delay `network-online.target` until IPs are acquired. How does ifstate handle this sort of thing?
