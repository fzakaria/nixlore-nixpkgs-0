From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dhcpcd: 10.3.2 -> 10.5.2
Date: Sat, 21 Nov 2026 17:48:31 +0000
Message-ID: <591315.rc4654127394@nixpkgs.nixlore.dev>
In-Reply-To: <591315.patch.ad2d527dd58f@nixpkgs.nixlore.dev>
References: <591315@nixpkgs.nixlore.dev> <591315.patch.ad2d527dd58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591315#discussion_r4654127394
X-GitHub-Login: booxter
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

If `dhcp-dns` is set by user (`echo 1.2.3.4`), we should not add this group. We should only set the group when the effective command matches the default one for dhcpcd.

```nix
networking.dhcpcd.readGroup = mkIf (
  useDhcpcd && cfg.dhcp-dns == dhcpcdDnsCommand
) (mkDefault "dhcpcd-read");
```
