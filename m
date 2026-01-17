From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 17 Jan 2026 16:15:25 +0000
Message-ID: <446307.rc2701253726@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2701253726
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

Why do we even include upstream unit here? Wouldn't it be better to just remove it and use a fully custom Nixpkgs-specific one?
