From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 16 Mar 2026 12:57:39 +0000
Message-ID: <478109.rc2940217073@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2936714750@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2936714750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2940217073
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -80,33 +64,53 @@ let
> [...]
> -        # virtualisation.vlans option).
> -        networking.extraHosts = flip concatMapStrings (attrNames nodes) (
> -          m':
> +        # Generate /etc/hosts by only including IP addresses from VLANs that
> +        # both the local machine and the remote machine share. This prevents
> +        # machines from trying to connect via unreachable interfaces (e.g.,
> +        # a Management VLAN) and ensures name resolution matches the
> +        # actual network topology of the test.

Of course! Thank you and your keen eyes!
