From: "Lajdre" <Lajdre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tern: init at 2.4.3
Date: Sat, 26 Sep 2026 11:57:53 +0000
Message-ID: <566903.rc4111300276@nixpkgs.nixlore.dev>
In-Reply-To: <566903.rc4110824328@nixpkgs.nixlore.dev>
References: <566903@nixpkgs.nixlore.dev> <566903.rc4110824328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566903#discussion_r4111300276
X-GitHub-Login: Lajdre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tern/package.nix b/pkgs/by-name/te/tern/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    export MIGRATE_TEST_DATABASE=test_db_migrate
> +    createdb "$MIGRATE_TEST_DATABASE"
> +    export MIGRATE_TEST_CONN_STRING="host=$PGHOST user=$PGUSER database=$MIGRATE_TEST_DATABASE sslmode=disable"
> +
> +    export TERN_TEST_CONFIG=$NIX_BUILD_TOP/tern-test.conf
> +    printf '[database]\nhost = %s\nuser = %s\ndatabase = %s\nsslmode = disable\n\n[data]\n' \
> +      "$PGHOST" "$PGUSER" "$PGDATABASE" > "$TERN_TEST_CONFIG"
> +    export TERN_TEST_CONN_STRING="host=$PGHOST user=$PGUSER database=$PGDATABASE sslmode=disable"

Yep, that seems better. I've also added more detailed comments, which will hopefully make it easier to understand
