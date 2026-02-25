From: "rstein" <rstein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: Add extraArgs option to rspamd module
Date: Wed, 25 Feb 2026 18:27:23 +0000
Message-ID: <484133.rc2854663763@nixpkgs.nixlore.dev>
In-Reply-To: <484133.rc2853485018@nixpkgs.nixlore.dev>
References: <484133@nixpkgs.nixlore.dev> <484133.rc2853485018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484133#discussion_r2854663763
X-GitHub-Login: rstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -478,7 +490,7 @@ in
>        restartTriggers = [ rspamdDir ];
>  
>        serviceConfig = {
> -        ExecStart = "${cfg.package}/bin/rspamd ${optionalString cfg.debug "-d"} -c /etc/rspamd/rspamd.conf -f";
> +        ExecStart = "${cfg.package}/bin/rspamd ${optionalString cfg.debug "-d"} ${toString cfg.extraArgs} -c /etc/rspamd/rspamd.conf -f";

Maybe using `lib.escapeShellArgs`... will test and get back to you.
