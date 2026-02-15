From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 15 Feb 2026 21:40:04 +0000
Message-ID: <446307.c3905232406@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3905232406
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue 1**

The `nobody:nogroup` credentials is expected, because those services use `DynamicUser`. You need to run `sudo systemd-run --pty -pUser=crowdsec -pDynamicUser=true -pStateDirectory="crowdsec crowdsec/hub crowdsec-firewall-bouncer-register" $SHELL` to be in the same conditions as `cscli` and the services.

Can you please try this version of the firewall-bouncer https://pastebin.com/LYXVGU7U (or if you prefer, it's on my fork `gaelj/nixpkgs` branch `gaelj-pkgs` commit `45fb5c4d017d8ad977306e0fe8b7efa50ceaf210`) ? There are some apiKeyFile-related changes in there that I haven't submitted yet which might help.

**Issue 2**

For `capi` registration to happen, `settings.config.api.server.online_client.credentials_path` must be supplied from the start. Set it to `"/var/lib/crowdsec/online_api_credentials.yaml"`, the file will be created automatically by `crowdsec-setup` (the file _must not_ exist before running setup). I guess the option's comment is misleading so I'll propose a fix.

EDIT:

You also need to provide the path to a file containing the enroll key that you get from app.crowdsec.net. For example:

```nix
services.crowdsec.settings.console.enrollKeyFile = config.age.secrets.${crowdSecEnrollKeySecretName}.path;
```

**Issue 3**

Yes crowdsec is going to need specific access to any logfiles it is expected to read. You might even need to add them to `systemd.services.crowdsec.serviceConfig.ReadOnlyPaths`.
