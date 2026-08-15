From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 15 Aug 2026 08:39:07 +0000
Message-ID: <524420.rc3788972782@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3788972782
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,125 @@
> [...]
> +          User = "root";
> +          WorkingDirectory = "/etc/pelican";
> +          LimitNOFILE = 4096;
> +          ExecStartPre = pkgs.writeShellScript "wings-pre" ''
> +            mkdir -p /etc/pelican /var/lib/pelican /var/log/pelican/install /tmp/pelican
> +            yq eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \
> +              ${storeConfig} ${cfg.secretEnvironmentFile} > /etc/pelican/config.yml
> +          '';

```suggestion
          LimitNOFILE = 4096;
          ExecStartPre = pkgs.writeShellScript "wings-pre" ''
            yq eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \
              ${storeConfig} ${cfg.secretEnvironmentFile} > /etc/pelican/config.yml
          '';
```

A. On first startup the `WorkingDirectory` doesn't exist and the service fails to start:
```console
Starting Pelican Wings Daemon...
Aug 15 01:16:51 hostname (26fzg5j05d45sg75hd2r49wmm6zbr9x3-wings-pre)[4031945]: wings.service: Changing to the requested working directory failed: No such file or directory
Aug 15 01:16:51 hostname (26fzg5j05d45sg75hd2r49wmm6zbr9x3-wings-pre)[4031945]: wings.service: Failed at step CHDIR spawning /nix/store/26fzg5j05d45sg75hd2r49wmm6zbr9x3-wings-pre: No such file or directory
```

Creating the directory before the service (re)starts allows it to work, so that directory should be created beforehand with, say, some tmpfiles rules.

B. The directories created in the `wings-pre` script should probably be made with tmpfiles rules anyways:
```nix
    systemd.tmpfiles.settings."10-pelican-wings" = {
      "/etc/pelican".d = { };
      "/var/lib/pelican".d = { };
      "/var/log/pelican/install".d = { };
      "/tmp/pelican".d = { };
    };
```
