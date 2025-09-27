From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 27 Sep 2025 13:14:14 +0000
Message-ID: <446307.rc2384163245@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2384163245
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -1,17 +1,17 @@
> [...]
>  let
>  
>    format = pkgs.formats.yaml { };
>  
>    rootDir = "/var/lib/crowdsec";
> -  stateDir = "${rootDir}/state";
> +  dataDir = "${rootDir}/data";
>    confDir = "/etc/crowdsec/";

Directories variables should omit the trailing `/`: this will reduce the risk of having double `/` when using them.

For example, in the `crowdsec-setup` script, I see `mkdir -p '/etc/crowdsec//hub/'`, and in the variables here: `confFile` has the value `/etc/crowdsec//config.yaml`
