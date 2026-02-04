From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Wed, 04 Feb 2026 16:33:12 +0000
Message-ID: <425872.rc2764892126@nixpkgs.nixlore.dev>
In-Reply-To: <425872.rc2762105882@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.rc2762105882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2764892126
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,331 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        StateDirectory = "booklore";
> +        ExecStartPre = "+${startupScript ''
> +          echo "ALTER USER '${cfg.database.user}'@'localhost' IDENTIFIED BY '$DATABASE_PASSWORD';" | ${pkgs.mariadb}/bin/mariadb
> +        ''}";

Yes, fixed that now
