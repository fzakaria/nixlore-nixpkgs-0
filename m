From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 12 Feb 2026 21:47:35 +0000
Message-ID: <446307.c3893572465@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3893572465
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the main blocker - the need to manually run `sudo systemd-tmpfiles --create` is now out of the way.

Trying out every `cscli` subcommand shows that only these 2 are failing:

```
 sudo cscli hubtest list
Error: cscli hubtest list: unable to load hubtest: while creating data dir: mkdir /.cache: read-only file system

 sudo cscli setup
Error: cscli setup: open /var/lib/crowdsec/data/detect.yaml: no such file or directory
```

Completions on the `cscli` command aren't working, because it's wrapped with `systemd-run`. I tried to fix this with this snippet (line 785):

```nix
environment = {
  systemPackages =
    let
      cscliWrapper = pkgs.symlinkJoin {
        name = "cscli";
        paths = [
          (pkgs.writeShellScriptBin "cscli" ''
            exec systemd-run \
              --quiet \
              --pty \
              --wait \
              --collect \
              --pipe \
              --property=ExecPaths="${cfg.settings.config.config_paths.plugin_dir}" \
              --property=User=${cfg.user} \
              --property=Group=${cfg.group} \
              --property=DynamicUser=true \
              --property=StateDirectory="crowdsec crowdsec/hub" \
              --property=StateDirectoryMode="0750" \
              --property=ConfigurationDirectory="crowdsec crowdsec/acquis.d" \
              --property=ConfigurationDirectoryMode="0750" \
              -- \
              ${lib.getExe configuredCscli} "$@"
          '')
          (pkgs.runCommand "cscli-completions" { } ''
            mkdir -p $out/share
            ln -s ${cfg.package}/share/bash-completion $out/share/bash-completion
            ln -s ${cfg.package}/share/zsh $out/share/zsh
            ln -s ${cfg.package}/share/fish $out/share/fish
          '')
        ];
      };
    in
    [ cscliWrapper ];
```

but it asks for the sudo password on each tab press, and displays every completion in duplicate... Which isn't ideal.

Other than that, I've been using it for a month with all optional features and it works really well.
