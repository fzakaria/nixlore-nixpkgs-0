From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Thu, 09 Oct 2025 03:51:28 +0000
Message-ID: <442841.rc2415499343@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2415499343
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/thumbor.nix b/nixos/modules/services/web-apps/thumbor.nix
> @@ -0,0 +1,131 @@
> [...]
> +      isSystemUser = true;
> +    };
> +
> +    systemd.services.thumbor = {
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig =
> +        let
> +          configFile = pkgs.writeText "thumbor_config.py" cfg.pythonConfig;

Consider making `pythonConfig` into a freeform `settings` option instead, there is `pkgs.formats.pythonVars` available. (will require changes to the test as well)
```suggestion
  cfg = config.services.thumbor;
  settingsFormat = pkgs.formats.pythonVars { };
in
{

  options.services.thumbor = with lib; {
    enable = mkEnableOption "thumbor";

    package = mkPackageOption pkgs "thumbor" { };

    port = mkOption {
      type = types.port;
      default = 8888;
      description = ''
        The port Thumbor listens to.
      '';
    };

    listenAddress = mkOption {
      type = types.str;
      default = "127.0.0.1";
      description = ''
        The address Thumbor listens to.
      '';
    };

    fileDescriptor = mkOption {
      type = types.nullOr types.str;
      default = null;
      description = ''
        The file descriptor number or path to Unix socket to listen for connections on (`port` and `listenAddress` will be ignored if this option is set).
      '';
    };

    settings = mkOption {
      type = settingsFormat.type;
      default = { };
      description = ''
        Configuration for thumbor.
        
        See <https://github.com/thumbor/thumbor/blob/master/thumbor/config.py> for available options.
        
        ::: {.warning}
        Do not put your keyfile in here! Use the `keyFile` option.
        :::
      '';
      example = lib.literalExpression ''
        let
          format = pkgs.formats.pythonVars { };
        in {
          _includes = [ "os" ];
        
          ACCESS_CONTROL_ALLOW_ORIGIN_HEADER = format.lib.mkRaw "os.environ[\"THUMBOR_ACCESS_CONTROL_ALLOW_ORIGIN_HEADER\"]";
        }
      '';
    };

    keyFile = mkOption {
      type = types.nullOr types.str;
      default = null;
      description = ''
        The path to the secret key file used to sign URLs.
      '';
    };

    logLevel = mkOption {
      type = types.enum [
        "debug"
        "info"
        "warning"
        "error"
        "critical"
        "notset"
      ];
      default = "warning";
      description = ''
        The level of messages to log.
      '';
    };

    debug = mkOption {
      type = types.bool;
      default = false;
      description = ''
        Whether to enable debug mode.
      '';
    };

    processes = mkOption {
      type = types.ints.unsigned;
      default = 1;
      description = ''
        Number of processes to start. Set to 0 to start a number of processes equal to the number of CPU cores.
      '';
    };
  };

  meta.maintainers = [ lib.maintainers.sephi ];

  config = lib.mkIf cfg.enable ({
    users.groups.thumbor = { };
    users.users.thumbor = {
      group = "thumbor";
      isSystemUser = true;
    };

    systemd.services.thumbor = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig =
        let
          configFile = settingsFormat.generate "thumbor_config.py" cfg.settings;
```
