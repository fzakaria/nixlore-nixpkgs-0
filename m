From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbguard: add ruleFolder option
Date: Sun, 06 Dec 2026 22:38:08 +0000
Message-ID: <490182.rc4819231979@nixpkgs.nixlore.dev>
In-Reply-To: <490182.patch.dabf490da38f@nixpkgs.nixlore.dev>
References: <490182@nixpkgs.nixlore.dev> <490182.patch.dabf490da38f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490182#discussion_r4819231979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
> @@ -193,7 +212,10 @@ in
>          wants = [ "systemd-udevd.service" ];
>  
>          # make sure an empty rule file exists
> -        preStart = ''[ -f "${ruleFile}" ] || touch ${ruleFile}'';
> +        preStart = ''
> +          [ -f "${ruleFile}" ] || touch ${ruleFile}
> +          [ -d "${cfg.ruleFolder}" ] || mkdir -p ${cfg.ruleFolder}
> +        '';

We should use tmpfiles.d for this
