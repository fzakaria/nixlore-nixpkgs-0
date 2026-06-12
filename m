From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Fri, 12 Jun 2026 00:52:23 +0000
Message-ID: <526068.rc3400000127@nixpkgs.nixlore.dev>
In-Reply-To: <526068.patch.baf28478fc0b@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev> <526068.patch.baf28478fc0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#discussion_r3400000127
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -156,10 +169,11 @@ let
> [...]
> -      optional (configVersion != null) (formatKeyValue "" "dovecot_config_version" configVersion)
> -      ++ optional (storageVersion != null) (formatKeyValue "" "dovecot_storage_version" storageVersion)
> +      optional (configVersion != null) (primitiveLinesFor "" "dovecot_config_version" configVersion)
> +      ++ optional (storageVersion != null) (primitiveLinesFor "" "dovecot_storage_version" storageVersion)
>        ++ optionals (cfg.includeFiles != [ ]) (map (f: "!include ${f}") cfg.includeFiles)
> -      ++ flatten (mapAttrsToList (formatKeyValue "") remainingSettings)
> +      ++ flatten (mapAttrsToList (primitiveLinesFor "") remainingSettings)
> +      ++ flatten (mapAttrsToList (sectionLinesFor "") remainingSettings)

Keep these as formatKeyValue so that is essentially the canonical format entry-point.

...also, hmm, these at the top should now be using optionals instead of optional, right, since it now returns a list instead of a single string?
