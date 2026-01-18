From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 18 Jan 2026 18:34:22 +0000
Message-ID: <446307.rc2702628877@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2701253726@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2701253726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2702628877
X-GitHub-Login: TornaxO7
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

Ooooooooooooooooh that's where the `Exec*` properties were coming from.
