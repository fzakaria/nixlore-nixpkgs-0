From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go2rtc: harden systemd service
Date: Sun, 19 Jul 2026 13:41:16 +0000
Message-ID: <490641.rc3610657390@nixpkgs.nixlore.dev>
In-Reply-To: <490641.patch.8727d88c0e24@nixpkgs.nixlore.dev>
References: <490641@nixpkgs.nixlore.dev> <490641.patch.8727d88c0e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490641#discussion_r3610657390
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
> @@ -110,6 +108,38 @@ in
> [...]
> +        RemoveIPC = true;
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"
> +          "AF_NETLINK"

Where did you find a netlink requirement?
