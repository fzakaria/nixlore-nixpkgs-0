From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weewx,nixos/weewx: init at 5.6.0, init module
Date: Sun, 01 Nov 2026 09:17:46 +0000
Message-ID: <580566.rc4434881262@nixpkgs.nixlore.dev>
In-Reply-To: <580566.patch.3b9db5de5ebf@nixpkgs.nixlore.dev>
References: <580566@nixpkgs.nixlore.dev> <580566.patch.3b9db5de5ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580566#discussion_r4434881262
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/weewx.nix b/nixos/modules/services/home-automation/weewx.nix
> @@ -0,0 +1,242 @@
> [...]
> +        ${lib.optionalString cfg.checkConfig ''
> +          ${weewxPackage}/bin/weectl debug --config=${activeConfigFile} --output=/dev/null
> +        ''}
> +      '';
> +
> +      serviceConfig = {
> +        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
> +        ExecStart = lib.concatStringsSep " " (

Joining `cfg.extraArgs` with spaces loses argument boundaries when an argument contains whitespace.

Could we use `config.systemd.lib.escapeSystemdExecArgs` instead here?
