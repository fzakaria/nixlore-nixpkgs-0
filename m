From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Wed, 28 Oct 2026 15:30:34 +0000
Message-ID: <524420.rc4402575264@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4395315832@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4395315832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4402575264
X-GitHub-Login: nullcubee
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

With the directory(-es), I mentioned that earlier: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3788972782 and I had thought the tmpfiles rules I suggested made it in, but I guess not. That would be my preferred solution. It's the same story with the panel, that needs several directories to be created as well.
