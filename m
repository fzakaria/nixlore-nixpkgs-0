From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 12:38:44 +0000
Message-ID: <437310.rc2303807048@nixpkgs.nixlore.dev>
In-Reply-To: <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.patch.a2c6b5e6af20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2303807048
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,961 @@
> [...]
> +        set -euo pipefail
> +        # cscli needs crowdsec on it's path in order to be able to run `cscli explain`
> +        export PATH="$PATH:${lib.makeBinPath [ cfg.package ]}"
> +                sudo=exec
> +        if [ "$USER" != "${cfg.user}" ]; then
> +          ${
> +            if config.security.sudo.enable then
> +              "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user}"

There's a missing single-quote before the last double quote (after `${cfg.user}`).
