From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dhcpcd: 10.3.2 -> 10.5.2
Date: Sat, 21 Nov 2026 19:11:02 +0000
Message-ID: <591315.rc4654507549@nixpkgs.nixlore.dev>
In-Reply-To: <591315.rc4654127394@nixpkgs.nixlore.dev>
References: <591315@nixpkgs.nixlore.dev> <591315.rc4654127394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591315#discussion_r4654507549
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
> @@ -151,5 +152,10 @@ in
>          else
>            throw "programs.captive-browser.dhcp-dns must be set"
>        );
> +
> +    # `dhcpcd -U` above needs read access to the dhcpcd control socket.
> +    networking.dhcpcd.readGroup = mkIf (

Done as suggested. The group is now set only when `dhcp-dns` uses the default dhcpcd command. I've checked that a custom `dhcp-dns`, NetworkManager, and disabling captive-browser all leave `readGroup` unset. I've updated the release note to cover this too.
