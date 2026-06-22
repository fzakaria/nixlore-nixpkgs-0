From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix default MySQL/Percona Server insecure authentication
Date: Mon, 22 Jun 2026 15:26:00 +0000
Message-ID: <534254.rc3453454507@nixpkgs.nixlore.dev>
In-Reply-To: <534254.rc3453061886@nixpkgs.nixlore.dev>
References: <534254@nixpkgs.nixlore.dev> <534254.rc3453061886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534254#discussion_r3453454507
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mysql-secure-root.nix b/nixos/tests/mysql/mysql-secure-root.nix
> @@ -0,0 +1,88 @@
> [...]
> +        # With secureRootByDefault = false, anyone can connect as root (default --initialize-insecure behavior)
> +        machine.succeed("sudo -u nobody mysql -u root -e 'SELECT 1;' 2>&1")
> +      '';
> +    };
> +
> +in
> +lib.mapAttrs (_: package: makeSecureRootTest { inherit package; }) mysqlPackages
> +// lib.mapAttrs (_: package: makeInsecureRootTest { inherit package; }) mysqlPackages

Good catch, thanks!
