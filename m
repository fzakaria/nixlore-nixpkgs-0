From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: wait for control server before autoconnect exits
Date: Thu, 19 Nov 2026 04:29:00 +0000
Message-ID: <589795.rc4624328562@nixpkgs.nixlore.dev>
In-Reply-To: <589795.patch.f7b38629a385@nixpkgs.nixlore.dev>
References: <589795@nixpkgs.nixlore.dev> <589795.patch.f7b38629a385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589795#discussion_r4624328562
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -241,6 +248,12 @@ in
>                    systemd-notify --ready
>                    exit 0
>                    ;;
> +                RunningFromCache)

`RunningFromCache` now keeps this service active, so its polling loop must tolrate `tailscale status` failures. WIth strict-shell `pipefail`, the `while state="$(getState)" condition exits the script successfully on on transient socket failure-for example during a `tailscaled` restart-leaving autoconnect inactive afterward. Please retry transient failures and likely make the unit `partOf = [ "tailscaled.service" ]`.
