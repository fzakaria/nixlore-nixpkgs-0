From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 2.6.3 -> 3.0.0
Date: Sun, 27 Jul 2025 17:20:12 +0000
Message-ID: <428872.rc2234066403@nixpkgs.nixlore.dev>
In-Reply-To: <428872.rc2234060917@nixpkgs.nixlore.dev>
References: <428872@nixpkgs.nixlore.dev> <428872.rc2234060917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428872#discussion_r2234066403
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kea/package.nix b/pkgs/by-name/ke/kea/package.nix
> @@ -4,87 +4,109 @@
> [...]
> -  ++ lib.optional withMysql "--with-mysql=${lib.getDev libmysqlclient}/bin/mysql_config";
> +  mesonFlags = [
> +    (lib.mesonOption "crypto" "openssl")
> +    (lib.mesonEnable "krb5" withKrb5)
> +    (lib.mesonEnable "mysql" withMysql)
> +    (lib.mesonEnable "netconf" false) # missing libyang-cpp, sysinfo, libsysrepo-cpp
> +    (lib.mesonEnable "postgresql" withPostgresql)
> +    (lib.mesonOption "runstatedir" "/run")

Yeah, proposing that default upstream would be good. For now, I'd like to keep it set to `/run`.
