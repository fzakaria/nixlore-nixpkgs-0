From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Fri, 23 Jan 2026 05:25:13 +0000
Message-ID: <482922.rc2719660429@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r2719660429
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -222,6 +390,216 @@ in
> [...]
> +      allowedIps = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;
> +        default = [ ];
> +        description = ''
> +          Limit the IP addresses which can connect to Periphery.
> +          Supports IPv4/IPv6 addresses and subnets.
> +          Empty list allows all connections.
> +        '';

The module allows `komodo-periphery` to run an inbound server on the default public bind address (`[::]`) with no authentication configured (`auth.corePublicKeys = [ ]` and `passkeys = [ ]`), as explicitly documented by “If neither these nor passkeys are provided, inbound connections will not be authenticated.” In this configuration, simply setting `services.komodo-periphery.enable = true` can expose a fully unauthenticated management API on `0.0.0.0:8120` (or the configured port), allowing any host that can reach the port to control Periphery. To harden this, require at least one authentication mechanism (non-empty `auth.corePublicKeys` or `passkeys`) whenever the inbound server is enabled and bound beyond localhost (or, at minimum, fail with an assertion or warning in such cases so users cannot accidentally deploy an unauthenticated public endpoint).
