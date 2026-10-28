From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Wed, 28 Oct 2026 16:14:09 +0000
Message-ID: <524420.rc4403095634@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4395315832@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4395315832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4403095634
X-GitHub-Login: keenanweaver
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

I've finally gotten around to test driving the module myself and agree it shouldn't be merged as it is right now. I'm going to be taking a look deeper to see what can be changed. I'm not very familiar with Pelican, but I think tmpfiles would be way better here.
