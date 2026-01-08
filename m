From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 08 Jan 2026 15:52:00 +0000
Message-ID: <478109.rc2672906281@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.d1386a426b5c@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.d1386a426b5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2672906281
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py b/nixos/modules/virtualisation/nspawn-container/run-nspawn/src/run_nspawn/__init__.py
> @@ -0,0 +1,264 @@
> [...]
> +                run_ip("link", "set", bridge_name, "up")
> +                run_ip("addr", "add", ipv4_addr, "dev", bridge_name)
> +                run_ip("addr", "add", ipv6_addr, "dev", bridge_name)
> +
> +        yield bridge_name
> +    finally:
> +        # To avoid racing against other nspawn containers that also
> +        # releasing this vlan, grab an exclusive lock.

The comment mentions "releasing this vlan" but should be "releasing this VLAN" (VLAN is an acronym and should be consistently capitalized as it is elsewhere in the codebase).
