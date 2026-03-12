From: "ohbe1jacobi" <ohbe1jacobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nzbget: configuration not respected
Date: Thu, 12 Mar 2026 17:36:24 +0000
Message-ID: <465880.c4048676211@nixpkgs.nixlore.dev>
In-Reply-To: <465880@nixpkgs.nixlore.dev>
References: <465880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465880#issuecomment-4048676211
X-GitHub-Login: ohbe1jacobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a workaround:
```nix
# Overwrite the conf file with NixOS-declared settings before each start so
# the web UI Settings page reflects the configured values rather than template defaults.
systemd.services.nzbget = {
    let
      cfgToString = v:
        if builtins.isBool v then (if v then "yes" else "no")
        else if builtins.isInt v then toString v
        else toString v;
      settingsFile = pkgs.writeText "nzbget-nixos.conf"
        (lib.concatStringsSep "\n"
          (lib.mapAttrsToList (k: v: "${k}=${cfgToString v}")
            config.services.nzbget.settings));
    in
    {
      # note: file location is hardcoded in service module
      preStart = lib.mkAfter ''
        cp ${settingsFile} /var/lib/nzbget/nzbget.conf
      '';
    };
};
```
If you're using sops-nix templates for secrets:
```nix
# in secrets.yaml:
# nzbget/server1/host: xxx
# nzbget/server1/user: xxx
# nzbget/server1/pass: xxx

sops.secrets = {
  "nzbget/server1/host" = {};
  "nzbget/server1/user" = {};
  "nzbget/server1/pass" = {};
};

sops.templates."nzbget-servers.conf" = {
  owner = config.services.nzbget.user;
  content = ''
    Server1.Active=yes
    Server1.Host=${config.sops.placeholder."nzbget/server1/host"}
    Server1.Port=563
    Server1.Encryption=yes
    Server1.Connections=8
    Server1.Username=${config.sops.placeholder."nzbget/server1/user"}
    Server1.Password=${config.sops.placeholder."nzbget/server1/pass"}
    Server1.CertVerification=strict
  '';
};
```
Then change the prestart to:
```nix
preStart = lib.mkAfter ''
  { cat ${settingsFile}; echo; cat ${config.sops.templates."nzbget-servers.conf".path}; } \
    > /var/lib/nzbget/nzbget.conf
'';
```

Disclosure:  AI assisted, human tested
