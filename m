From: "rafaelcga" <rafaelcga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 15 Apr 2026 14:36:42 +0000
Message-ID: <446307.c4252971854@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4252971854
X-GitHub-Login: rafaelcga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to translate your config setup into the already defined `setupScript`. With this, I think you can remove the need to `chown` in the `crowdsec-setup.service`, and allow for user defined configuration paths. It works on my machine, but if you find it useful and decide to include it, it might be worth to test it.
```nix
setupScript =
let
  maybeInstall =
    let
      argString = arg: lib.concatMapStringsSep " " lib.escapeShellArg arg;
    in
    x:
    lib.optionalString (
      builtins.isList cfg.hub.${x} && cfg.hub.${x} != [ ]
    ) "cscli ${lib.toLower x} install ${argString cfg.hub.${x}}";

  maybeCopyFile = src: dst: ''
    if [ ! -e "${dst}" ]; then
      install ${src} ${dst}
    fi
  '';

  installNotificationPlugin = name: ''
    install -m 551 -D ${cfg.package}/libexec/crowdsec/plugins/notification-${name} ${cfg.settings.config.config_paths.plugin_dir}/notification-${name}
  '';

  copyYamlList =
    list: targetDir:
    lib.concatImapStringsSep "\n" (
      idx: item:
      "cp -f \"${yaml.generate "crowdsec-setting.yaml" item}\" \"${config_paths.config_dir}/${targetDir}/${toString idx}-nixos-generated.yaml\""
    ) list;
in
pkgs.writeShellApplication {
  name = "crowdsec-setup";
  runtimeInputs = [
    cfg.package
    pkgs.coreutils
  ];
  text = ''
    echo "Creating directories..."
    mkdir -p "${config_paths.config_dir}"
    mkdir -p "${config_paths.data_dir}"
    mkdir -p "${config_paths.hub_dir}"
    mkdir -p "${config_paths.notification_dir}"
    mkdir -p "${config_paths.config_dir}/scenarios"
    mkdir -p "${config_paths.config_dir}/parsers/s00-raw"
    mkdir -p "${config_paths.config_dir}/parsers/s01-parse"
    mkdir -p "${config_paths.config_dir}/parsers/s02-enrich"
    mkdir -p "${config_paths.config_dir}/postoverflows/s01-whitelist"
    mkdir -p "${config_paths.config_dir}/contexts"
    mkdir -p "${cfg.settings.config.crowdsec_service.acquisition_dir}"

    echo "Creating config files..."
    cp -f "${cfg.package}/share/crowdsec/config/config.yaml" "${config_paths.config_dir}/config.yaml"
    cp -f "${yaml.generate "config.yaml.local" cfg.settings.config}" "${config_paths.config_dir}/config.yaml.local"
    # Generates enumerated YAMLs from the config lists
    ${copyYamlList cfg.settings.acquisitions "acquis.d"}
    ${copyYamlList cfg.settings.scenarios "scenarios"}
    ${copyYamlList cfg.settings.parsers.s00Raw "parsers/s00-raw"}
    ${copyYamlList cfg.settings.parsers.s01Parse "parsers/s01-parse"}
    ${copyYamlList cfg.settings.parsers.s02Enrich "parsers/s02-enrich"}
    ${copyYamlList cfg.settings.postOverflows.s01Whitelist "postoverflows/s01-whitelist"}
    ${copyYamlList cfg.settings.contexts "contexts"}
    ${copyYamlList cfg.settings.notifications "notifications"}

    # to be able to create notifications
    echo "Installing notification plugins..."
    ${installNotificationPlugin "dummy"}
    ${installNotificationPlugin "email"}
    ${installNotificationPlugin "file"}
    ${installNotificationPlugin "http"}
    ${installNotificationPlugin "sentinel"}
    ${installNotificationPlugin "slack"}
    ${installNotificationPlugin "splunk"}

    echo "Creating files..."

    ${maybeCopyFile "${cfg.package}/share/crowdsec/config/console.yaml" cfg.settings.config.api.server.console_path}
    ${maybeCopyFile "${cfg.package}/share/crowdsec/config/detect.yaml" "${cfg.settings.config.config_paths.data_dir}/detect.yaml"}

    # NOTE: THE CODE BELOW NEEDS TO STAY BELOW
    #       Don't move code logic below this comment to the top of this comment because
    #       the order in which the commands are gonna be executed is relevant!
    echo "Updating hub..."

    cscli hub update

    echo "Installing resources..."

    ${maybeInstall "collections"}
    ${maybeInstall "scenarios"}
    ${maybeInstall "parsers"}
    ${maybeInstall "postoverflows"}
    ${maybeInstall "appsec-configs"}
    ${maybeInstall "appsec-rules"}

    ${lib.optionalString (cfg.settings.config.api.server.online_client.credentials_path != null) ''
      if [ ! -s "${cfg.settings.config.api.server.online_client.credentials_path}" ]; then
        echo "No local online API credentials created. Registering..."
        cscli capi register
      fi
    ''}

    ${lib.optionalString cfg.settings.config.api.server.enable ''
      if [ ! -s ${cfg.settings.config.api.client.credentials_path} ]; then
        echo "No local API credentials currently created. Generating local API credentials..."
        cscli machines add "${cfg.name}" --auto --file ${cfg.settings.config.api.client.credentials_path}
      fi
    ''}

    ${lib.optionalString (cfg.settings.console.enrollKeyFile != null) ''
      if [ -e "$CREDENTIALS_DIRECTORY/enrollKeyFile" ]; then
        echo "Enrolling to the online console..."
        cscli console enroll "$(<"$CREDENTIALS_DIRECTORY/enrollKeyFile")" --name ${cfg.name}
      fi
    ''}
    echo "Completed crowdsec setup"
  '';
};
```
