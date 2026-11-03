From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weewx,nixos/weewx: init at 5.6.0, init module
Date: Tue, 03 Nov 2026 03:08:32 +0000
Message-ID: <580566.rc4450520295@nixpkgs.nixlore.dev>
In-Reply-To: <580566.patch.3b9db5de5ebf@nixpkgs.nixlore.dev>
References: <580566@nixpkgs.nixlore.dev> <580566.patch.3b9db5de5ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580566#discussion_r4450520295
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/weewx.nix b/nixos/modules/services/home-automation/weewx.nix
> @@ -0,0 +1,243 @@
> [...]
> +        ExecStart = utils.escapeSystemdExecArgs (
> +          [
> +            "${weewxPackage}/bin/weewxd"
> +            activeConfigFile
> +          ]
> +          ++ cfg.extraArgs
> +        );
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";

WeeWX 5.5.2 does not appear to handle `SIGHUP`. Its upstream daemon only registers a handler for `SIGTERM`.So as a result, `systemctl reload weewx` would terminate the daemon instead of reloading its configuration. Since systemd considers `SIGHUP` a clean exit for `Restart=on-failure`, the service would not automatically restart.

Could we remove `ExecReload` here? Upstream documents restarting the service to apply configuration changes, and advertising a reload operation that can stop data collection seems problematic.
