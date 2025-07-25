From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Fri, 25 Jul 2025 17:07:36 +0000
Message-ID: <426875.rc2231632508@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2218181631@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2218181631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2231632508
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

Whoops, forgot I was looking at a module, not a package.

https://github.com/NixOS/nixpkgs/blob/3e9c7e5c0dabf27e365d553630990a64a1f340ab/nixos/modules/services/security/crowdsec.nix#L469-L470

This feels like something that should be handled in the package.

https://github.com/NixOS/nixpkgs/blob/3e9c7e5c0dabf27e365d553630990a64a1f340ab/nixos/modules/services/security/crowdsec.nix#L471-L475

This looks fine.
Of note: I believe sudo will drop most environment variables (*by default*); that may or may not be desirable.

I’d probably take after [paperless][1] and try to make it a little more robust,
```nix
        sudo=exec
        if [ "$USER" != "${cfg.user}" ]; then
          ${
             if config.security.sudo.enable then
               "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user}"
             else
               ">&2 echo 'Aborting, cscli must be run as user `${cfg.user}`!'; exit 2"
           }
        fi     
        $sudo ${lib.getExe' cfg.package "cscli"} -c=${configFile} "$@"
```

but most modules use the pattern exactly as already written, so I have no objections either way.

[1]: https://github.com/NixOS/nixpkgs/blob/3ff0e34b1383648053bba8ed03f201d3466f90c9/nixos/modules/services/misc/paperless.nix#L52-L68
