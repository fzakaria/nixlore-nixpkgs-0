From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mautrix-meta: add new instagram mode, fix tests
Date: Fri, 07 Aug 2026 01:28:35 +0000
Message-ID: <549465.rc3732830761@nixpkgs.nixlore.dev>
In-Reply-To: <549465.rc3731451959@nixpkgs.nixlore.dev>
References: <549465@nixpkgs.nixlore.dev> <549465.rc3731451959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549465#discussion_r3732830761
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/mautrix-meta-postgres.nix b/nixos/tests/matrix/mautrix-meta-postgres.nix
> @@ -90,12 +90,20 @@ in
> [...]
> +              allow = false;
> +              default = false;
> +              require = false;
> +            };
> +
> +            database = {
> +              type = "postgres";
> +              uri = "postgres:///mautrix-meta-instagram?host=/var/run/postgresql";

The database and PostgreSQL role are named `mautrix-meta-instagram` to enable zero-configuration, passwordless peer authentication over UNIX sockets.
The bridge's systemd service runs as the system user `mautrix-meta-instagram`. For peer authentication to succeed, the PostgreSQL role name must exactly match this system username.
