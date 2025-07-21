From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Mon, 21 Jul 2025 04:49:34 +0000
Message-ID: <426875.rc2218181631@nixpkgs.nixlore.dev>
In-Reply-To: <426875.r3036398967@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.r3036398967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2218181631
X-GitHub-Login: acuteaangle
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

Would [`wrapProgram`][1] ([full docs][2]) from [make(Binary)Wrapper][3] be a simpler solution here?

[1]: https://nixos.org/manual/nixpkgs/stable/#fun-wrapProgram
[2]: https://github.com/NixOS/nixpkgs/blob/3ad602a5104b81ac1e2c6c68494ae946e2a4eb41/pkgs/build-support/setup-hooks/make-wrapper.sh#L10-L38
[3]: https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper
