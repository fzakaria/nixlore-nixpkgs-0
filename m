From: "datosh" <datosh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Mon, 04 Aug 2025 17:28:34 +0000
Message-ID: <426493.rc2252175971@nixpkgs.nixlore.dev>
In-Reply-To: <426493.rc2247046649@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.rc2247046649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2252175971
X-GitHub-Login: datosh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opkssh/opkssh.nix b/nixos/modules/services/networking/opkssh/opkssh.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    users.groups.${cfg.group} = { };
> +    users.users.${cfg.user} = {
> +      isSystemUser = true;
> +      description = "OpenPubkey OpenID Connect SSH User";
> +      group = cfg.group;
> +    };

Yeah this is mostly about least priviledge see [opkssh install script](https://github.com/openpubkey/opkssh/blob/a6119cbc2a788629f44af807d2a1213a84ae9da7/scripts/install-linux.sh#L346-L363), there is no well-known number required.
