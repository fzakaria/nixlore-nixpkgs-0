From: "PatrickShaw" <PatrickShaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 2.6.3 -> 3.0.0
Date: Sun, 27 Jul 2025 17:14:30 +0000
Message-ID: <428872.rc2234064869@nixpkgs.nixlore.dev>
In-Reply-To: <428872.rc2234060917@nixpkgs.nixlore.dev>
References: <428872@nixpkgs.nixlore.dev> <428872.rc2234060917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428872#discussion_r2234064869
X-GitHub-Login: PatrickShaw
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

> That means it will use the /var/run indirection, no?

Yes, it would indeed although i'd argue rather than overriding the defaults in Nix we should probably upstream the change to: https://gitlab.isc.org/isc-projects/kea/-/blob/e933b13a8637170f32fd6666bc576fa72073f7a6/meson.build#L77

directly given `/run` it's a modern FHS standard
