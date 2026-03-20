From: "rafaelcga" <rafaelcga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 20 Mar 2026 17:09:42 +0000
Message-ID: <446307.c4099652060@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4099652060
X-GitHub-Login: rafaelcga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I was also trying out this PR in my server. I had a similar issue when installing collections due to the binary trying to search in `crowdsec/state/hub`.

To fix it I changed the default `hub_dir` option, and modified the `cscli` wrapper and the `createServiceConfig`'s `StateDirectory`:

```nix
default = "${config_paths.data_dir}/state/hub";
```

```nix
StateDirectory = "crowdsec crowdsec/state crowdsec/state/hub";
```

I also had to modify the firewall bouncer, as with the current configuration of the module, it does not allow the service to write file logs:

```nix
services.crowdsec-firewall-bouncer.settings = {
  # FIX: Standard log_dir (maybe go further to account for user defined ones
  # in the systemd-service with ReadWritePaths and such)
  log_dir = lib.mkDefault "/var/log/crowdsec-firewall-bouncer";
  ...
 };

...

systemd.services.crowdsec-firewall-bouncer = {
  ...
  serviceConfig = {
    # FIX: Explicitly grant write access to the log directory
    LogsDirectory = "crowdsec-firewall-bouncer";
    ...
  };
};
```

Also, you could safely remove `cleanConfigDirs`, `createConfigDirs`,  `setupConfigDirs` and `overwriteInstallConfigDir` from the `crowdsec.nix` module, as they are no longer being used in the current state of the file.
