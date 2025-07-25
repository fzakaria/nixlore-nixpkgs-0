From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Fri, 25 Jul 2025 19:36:23 +0000
Message-ID: <426875.rc2231879419@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2218181631@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2218181631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2231879419
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,924 @@
> [...]
> +        # cscli needs crowdsec on it's path in order to be able to run `cscli explain`
> +        export PATH="$PATH:${lib.makeBinPath [ cfg.package ]}"
> +        sudo=exec
> +        if [ "$USER" != "${cfg.user}" ]; then
> +            sudo='exec /run/wrappers/bin/sudo -u ${cfg.user}'
> +        fi
> +        $sudo ${lib.getExe' cfg.package "cscli"} -c=${configFile} "$@"
> +      '';

Yeah, we can adjust `cscli` to have `crowdsec` in the path
