From: "daimond113" <daimond113@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: rename mariadb exes due to deprecation
Date: Fri, 14 Nov 2025 16:38:53 +0000
Message-ID: <461420.rc2528192360@nixpkgs.nixlore.dev>
In-Reply-To: <461420.rc2528141835@nixpkgs.nixlore.dev>
References: <461420@nixpkgs.nixlore.dev> <461420.rc2528141835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461420#discussion_r2528192360
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -590,10 +595,10 @@ in
> [...]
>              # or it will fail to init the database while joining, so we get in an broken non recoverable state
>              # so we wait until we have an synced state
> -            if ${cfg.package}/bin/mysql -u ${superUser} -N -e "SHOW VARIABLES LIKE 'wsrep_on'" 2>/dev/null | ${lib.getExe' pkgs.gnugrep "grep"} -q 'ON'; then
> +            if ${cfg.package}/bin/${binaryPrefix} -u ${superUser} -N -e "SHOW VARIABLES LIKE 'wsrep_on'" 2>/dev/null | ${lib.getExe' pkgs.gnugrep "grep"} -q 'ON'; then
>                echo "Galera cluster detected, waiting for node to be synced..."
>                while true; do
> -                STATE=$(${cfg.package}/bin/mysql -u ${superUser} -N -e "SHOW STATUS LIKE 'wsrep_local_state_comment'" | ${lib.getExe' pkgs.gawk "awk"} '{print $2}')
> +                STATE=$(${cfg.package}/bin/${binaryPrefix} -u ${superUser} -N -e "SHOW STATUS LIKE 'wsrep_local_state_comment'" | ${lib.getExe' pkgs.gawk "awk"} '{print $2}')

Should I edit only the ones which I've modified, or should I apply this change everywhere (e.g. `${cfg.package}/bin/galera_recovery`)?
