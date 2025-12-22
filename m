From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: document difference between postgresql.target and postgresql.service
Date: Mon, 22 Dec 2025 19:23:36 +0000
Message-ID: <473313.rc2640985575@nixpkgs.nixlore.dev>
In-Reply-To: <473313.patch.7a6ec4a99d30@nixpkgs.nixlore.dev>
References: <473313@nixpkgs.nixlore.dev> <473313.patch.7a6ec4a99d30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473313#discussion_r2640985575
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -485,6 +485,37 @@ with hardening, it's considered a bug.
> [...]
> +
> +It's also possible to wait for `postgresql.service` instead, however that has a slightly different meaning:
> +
> +* `postgresql.service` is `active` if the database is __at least__ in read-only mode.
> +* `postgresql.target` is `active` if the database is either in __read-write__ mode or a standby server.
> +
> +This is implemented by making `postgresql.target` wait for `postgresql-setup.service` which
> +waits for the database to be fully up and apply the changes necessary for `ensureUsers`.

```suggestion
This is implemented by making `postgresql.target` wait for `postgresql-setup.service` which
waits for the database to be fully up and applies the changes necessary for `ensureUsers`.
```

(it's the postgresql-setup service who applies the changes, right?)
