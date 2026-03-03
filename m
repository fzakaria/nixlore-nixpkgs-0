From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 03 Mar 2026 15:17:16 +0000
Message-ID: <478109.rc2878876957@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.7f6ea2a15f67@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.7f6ea2a15f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2878876957
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/containers.nix b/nixos/tests/nixos-test-driver/containers.nix
> @@ -0,0 +1,77 @@
> [...]
> +    c12.wait_for_unit("network-online.target")
> +
> +    # Confirm containers in vlan 1 can talk to each other.
> +    c1.succeed("ping -c 1 c12")
> +    c12.succeed("ping -c 1 c1")
> +
> +    # Confirm containers in vlan 2 can talk to each other.
> +    # <<< c2.succeed("ping -c 1 c12")  # <<< TODO: this doesn't work because c12's "primary ip" is for vlan 1

Reminder that these conflict markers are still present.
