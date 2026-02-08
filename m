From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/captive-browser: replace throw with assertion
Date: Sun, 08 Feb 2026 03:08:43 +0000
Message-ID: <488157.rc2778428289@nixpkgs.nixlore.dev>
In-Reply-To: <488157.patch.a4f7fd7c2bd4@nixpkgs.nixlore.dev>
References: <488157@nixpkgs.nixlore.dev> <488157.patch.a4f7fd7c2bd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488157#discussion_r2778428289
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
> @@ -122,6 +122,16 @@ in
> [...]
> +      {
> +        assertion =
> +          config.networking.networkmanager.enable
> +          || config.networking.dhcpcd.enable
> +          || config.networking.useNetworkd;
> +        message = "captive-browser only works with NetworkManager, dhcpcd or networkd.";
> +      }
> +    ];

captive-browser is usable without them as long as the user sets `dhcp-dns` to some command that returns the DNS server to use.

I guess one option here is simply to assert that `dhcp-dns` is not an empty string?
