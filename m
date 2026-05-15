From: "betaigeuze" <betaigeuze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: journalctl datasources stop immediately when PrivateUsers=true hides the systemd-journal group
Date: Fri, 15 May 2026 13:37:44 +0000
Message-ID: <509038.c4460216961@nixpkgs.nixlore.dev>
In-Reply-To: <509038@nixpkgs.nixlore.dev>
References: <509038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509038#issuecomment-4460216961
X-GitHub-Login: betaigeuze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for taking the time!

I adjusted my config accordingly.
Here's what it looks like now:
```nix
{
  lib,
  config,
  pkgs,
  ...
}:
let
  crowdsec-package = pkgs.callPackage ../../tmp/package.nix { };
in
{

  disabledModules = [
    "services/security/crowdsec.nix"
    "services/security/crowdsec-firewall-bouncer.nix"
  ];

  imports = [
    ../../tmp/crowdsec-modules/crowdsec.nix
    ../../tmp/crowdsec-modules/crowdsec-firewall-bouncer.nix
  ];

  options = {
    crowdsec.enable = lib.mkEnableOption "Enables my crowdsec config";
  };

  config = lib.mkIf config.crowdsec.enable {
    services.crowdsec = {
      enable = true;
      package = crowdsec-package;

      settings.config = {
      # I tried leaving this out, but was getting an authentication error due to a missing file - see below
      client.credentials_path = "/var/lib/crowdsec/state/lapi-credentials.yaml";  
      api.server = {
          listen_uri = "127.0.0.1:8081";
          online_client.credentials_path = "/var/lib/crowdsec/state/online_api_credentials.yaml";
        };
      };
      hub.collections = [
        "crowdsecurity/sshd"
        "crowdsecurity-traefik"
      ];
    };
    services.crowdsec-firewall-bouncer = {
      enable = true;
    };
  };
}
```

I reduced this by quite a bit to make sure I can nail down the issue and took some reference from [this](https://github.com/1randomguy/nixconfig/blob/c42af0f1d76f6539d3a9ec41bf1b05593699c2ce/modules/nixos/homelab/services/crowdsec.nix) fine gentleman's supposedly working config.

The `lapi-credentials` are still causing me issues.
Although the client credential path should be set by default, it seems that it does not create the file, when I remove this option.
I get:
```bash
loading api client: while reading yaml file: open /var/lib/crowdsec/data/local_api_credentials.yaml: no such file or directory"
```

When I add it, I get a different issue though, saying:
```bash
May 15 15:35:44 nixos crowdsec[196514]: time="2026-05-15T15:35:44+02:00" level=info msg="Error machine login for nixos : ent: machine not found "
May 15 15:35:44 nixos crowdsec[196514]: time="2026-05-15T15:35:44+02:00" level=info msg="127.0.0.1 - [Fri, 15 May 2026 15:35:44 CEST] \"POST /v1/watchers/login HTTP/1.1 401 508.871µs \"crowdsec/v1.7.6-linux\" \"" module=lapi
May 15 15:35:44 nixos crowdsec[196514]: time="2026-05-15T15:35:44+02:00" level=info msg="attempt 1 out of 2"
May 15 15:35:44 nixos crowdsec[196514]: time="2026-05-15T15:35:44+02:00" level=info msg="Error machine login for nixos : ent: machine not found "
May 15 15:35:44 nixos crowdsec[196514]: time="2026-05-15T15:35:44+02:00" level=info msg="127.0.0.1 - [Fri, 15 May 2026 15:35:44 CEST] \"POST /v1/watchers/login HTTP/1.1 401 276.402µs \"crowdsec/v1.7.6-linux\" \"" module=lapi
May 15 15:35:44 nixos crowdsec[196514]: time="2026-05-15T15:35:44+02:00" level=info msg="attempt 2 out of 2"
May 15 15:35:44 nixos crowdsec[196514]: time="2026-05-15T15:35:44+02:00" level=info msg="Error machine login for nixos : ent: machine not found "
May 15 15:35:44 nixos crowdsec[196514]: time="2026-05-15T15:35:44+02:00" level=info msg="127.0.0.1 - [Fri, 15 May 2026 15:35:44 CEST] \"POST /v1/watchers/login HTTP/1.1 401 210.245µs \"crowdsec/v1.7.6-linux\" \"" module=lapi
May 15 15:35:44 nixos crowdsec[196514]: time="2026-05-15T15:35:44+02:00" level=info msg="max attempts reached for status code 401"
May 15 15:35:44 nixos crowdsec[196514]: time="2026-05-15T15:35:44+02:00" level=fatal msg="crowdsec init: while initializing LAPIClient: authenticate watcher (nixos): API error: ent: machine not found"
```

Note that I adjust the `api.server.listen_uri` to 8081, because it is already used by traefik on this system. Could this affect anything?
