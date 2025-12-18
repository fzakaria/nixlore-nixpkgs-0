From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: don't perform postgresql-setup when in standby mode
Date: Thu, 18 Dec 2025 10:13:08 +0000
Message-ID: <469863.rc2630409809@nixpkgs.nixlore.dev>
In-Reply-To: <469863.patch.b67248cd5911@nixpkgs.nixlore.dev>
References: <469863@nixpkgs.nixlore.dev> <469863.patch.b67248cd5911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469863#discussion_r2630409809
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/postgresql-replication.nix b/nixos/tests/postgresql/postgresql-replication.nix
> @@ -0,0 +1,125 @@
> [...]
> +        replica.wait_until_succeeds(
> +            "sudo -u postgres psql -c 'SELECT * FROM test_replication;' | grep hello",
> +            timeout=30
> +        )
> +
> +        with subtest("Verify replica is in recovery mode"):
> +            result = replica.succeed("sudo -u postgres psql -tAc 'SELECT pg_is_in_recovery();'")
> +            assert result.strip() == "t", f"Expected replica to be in recovery mode, got: {result}"

These days you can also write `t.assertEqual(result.strip(), "t")` and you'll get the message with expected/actual automatically.

All methods from python's `unittest` are available.
