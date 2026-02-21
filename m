From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scrutiny: harden systemd service
Date: Sat, 21 Feb 2026 07:13:49 +0000
Message-ID: <490630.rc2835931364@nixpkgs.nixlore.dev>
In-Reply-To: <490630.patch.eb0e2e28a594@nixpkgs.nixlore.dev>
References: <490630@nixpkgs.nixlore.dev> <490630.patch.eb0e2e28a594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490630#discussion_r2835931364
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
> @@ -236,6 +236,40 @@ in
> [...]
> +          ProtectSystem = "strict";
> +          ProtectProc = "invisible";
> +          ProcSubset = "pid";
> +          RestrictAddressFamilies = [
> +            "AF_NETLINK"
> +            "AF_INET"
> +            "AF_INET6"
> +          ];

If someone sets `web.listen.host` to a hostname instead of an IP, the `postStart` health check will try to resolve it, probably hit nscd over a Unix socket, and fail. That's already an issue in the existing module, but this hardening makes it fail loudly instead of silently. Might be worth a comment.
