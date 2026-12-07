From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: add AF_NETLINK to RestrictAddressFamilies
Date: Mon, 07 Dec 2026 01:04:05 +0000
Message-ID: <598523.rc4819853565@nixpkgs.nixlore.dev>
In-Reply-To: <598523.patch.01fc70c65b9f@nixpkgs.nixlore.dev>
References: <598523@nixpkgs.nixlore.dev> <598523.patch.01fc70c65b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598523#discussion_r4819853565
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -852,6 +852,7 @@ in
>          RestrictAddressFamilies = [
>            "AF_INET"
>            "AF_INET6"
> +          "AF_NETLINK" # Needed for USB access (for USB Coral for example)

If that is really needed it should be made conditional on `withCoralUSB`.
