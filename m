From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Tue, 27 Oct 2026 23:25:45 +0000
Message-ID: <524420.rc4395315832@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4395315832
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +        serviceConfig = {
> +          User = "root";
> +          LimitNOFILE = 4096;
> +          ExecStartPre = pkgs.writeShellScript "wings-pre" ''
> +            yq eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \
> +              ${storeConfig} ${cfg.secretConfigurationFile} > /etc/pelican/config.yml
> +          '';

```suggestion
          ExecStartPre = pkgs.writeShellScript "wings-pre" ''
            ${pkgs.coreutils}/bin/install -d -m 0700 /etc/pelican
            ${pkgs.yq-go}/bin/yq eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \
            ${storeConfig} ${cfg.secretConfigurationFile} > /etc/pelican/config.yml
          '';
```
The directory needs to be created first.
And the paths were missing.
