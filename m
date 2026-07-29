From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 11:03:08 +0000
Message-ID: <543303.rc3673553044@nixpkgs.nixlore.dev>
In-Reply-To: <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3673553044
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +
> +        CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
> +        AmbientCapabilities = [ "CAP_NET_ADMIN" ];
> +
> +        NoNewPrivileges = true;
> +        ProtectSystem = "full";
> +        ProtectHome = "read-only";

It's not immediately clear to me why the compat translation worker should have read-only access to home directories or `/run/user`. If it does, could you leave a comment explaining the reasoning?
