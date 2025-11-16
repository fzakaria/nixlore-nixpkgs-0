From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sun, 16 Nov 2025 19:03:02 +0000
Message-ID: <442841.rc2532165108@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2532165108
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/thumbor.nix b/nixos/modules/services/web-apps/thumbor.nix
> @@ -0,0 +1,169 @@
> [...]
> +            processes = cfg.processes;
> +          };
> +        in
> +        {
> +          ExecStart = ''${lib.getExe cfg.package} --use-environment 1 ${startOptions}'';
> +          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
> +          User = "thumbor";
> +          Group = "thumbor";

Ref comment about socket activation.

Also removed the user for `DynamicUser`.

```suggestion
    services.thumbor.settings.NON_BLOCKING_SOCKETS = true;

    systemd.sockets.thumbor = {
      description = "HTTP-based thumbnail service";
      wantedBy = [ "sockets.target" ];
      listenStreams = [ cfg.listenStream ];
      socketConfig = {
        SocketMode = "0660";
      };
    };

    systemd.services.thumbor = {
      description = "HTTP-based thumbnail service";
      serviceConfig =
        let
          configFile = settingsFormat.generate "thumbor_config.py" cfg.settings;

          startOptions = lib.cli.toGNUCommandLineShell { } {
            c = configFile;
            l = cfg.logLevel;
            f = 3;
            k = cfg.keyFile;
            d = cfg.debug;
            processes = cfg.processes;
          };
        in
        {
          DynamicUser = true;
          ExecStart = ''${lib.getExe cfg.package} --use-environment 1 ${startOptions}'';
          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
```
