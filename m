From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 18 Jan 2026 17:22:44 +0000
Message-ID: <446307.rc2702583462@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2701253726@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2701253726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2702583462
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,474 +445,432 @@ in
> [...]
> +
> +                ProtectKernelLogs = false;
> +                CapabilityBoundingSet = [
> +                  " " # Reset all capabilities to an empty set
> +                  "CAP_SYSLOG" # to be able to read syslog
> +                ];
> +                ExecReload = [
> +                  " " # This is needed to clear the ExecReload definitions from upstream

What's the point of [bundling the systemd unit](https://github.com/NixOS/nixpkgs/blob/e4bae1bd10c9c57b2cf517953ab70060a828ee6f/pkgs/by-name/cr/crowdsec/package.nix#L45-L47) when we override every vaule for the service anyway? I suggest dropping this path from the package and removing `" "` prefixes in the module.
