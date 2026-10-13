From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 13 Oct 2026 05:44:02 +0000
Message-ID: <535319.rc4255130433@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc4069740493@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc4069740493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r4255130433
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -496,490 +666,347 @@ in
> [...]
> 
>        warnings =
>          [ ]
> -        ++ lib.optionals (cfg.localConfig.profiles == [ ]) [
> -          "By not specifying profiles in services.crowdsec.localConfig.profiles, CrowdSec will not react to any alert by default."
> +        ++ lib.optionals (cfg.showDataDirBreakingChange) [
> +          "BREAKING CHANGE: If there are any errors from `crowdsec-setup`, please remove its data directory (`rm -rf /var/lib/crowdsec`) and try rebuilding your nixos config then."
> +        ]

This is not yet resolved, the warning is still there, while IMO not providing benefit.
