From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Wed, 17 Jun 2026 12:22:02 +0000
Message-ID: <453557.rc3428048554@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.ce6be70e00bf@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.ce6be70e00bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3428048554
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/account-utils.nix b/nixos/modules/security/account-utils.nix
> @@ -0,0 +1,78 @@
> [...]
> +      services."pwaccessd@".serviceConfig.ExecStart = [
> +        ""
> +        (toString (
> +          [
> +            "${lib.getLib cfg.package}/libexec/pwaccessd"
> +          ]
> +          ++ cfg.extraArgs
> +        ))

I think it would be better to set
```nix
systemd.services.pwaccessd.environment.PWACCESSD_OPTS = lib.escapeShellArgs cfg.extraArgs;
```
here. Currently we are dropping `-s` which is needed when doing socket activation.

The env var seems like the nicer way to add extra args and is already wired up by upstream.
