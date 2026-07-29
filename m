From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 12:22:12 +0000
Message-ID: <543303.rc3674145453@nixpkgs.nixlore.dev>
In-Reply-To: <543303.rc3673553044@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.rc3673553044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3674145453
X-GitHub-Login: s0me1newithhand7s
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

ugh, bc my hardening is complicated 
i prefer that i'll clean up restriction i caused by covering holes, rather than face long-term security risks bc i haven't considered that translation worker might have holes
