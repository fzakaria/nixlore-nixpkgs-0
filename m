From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.pgroonga: 4.0.5 -> 4.0.9
Date: Sun, 27 Sep 2026 12:01:21 +0000
Message-ID: <566413.rc4115256740@nixpkgs.nixlore.dev>
In-Reply-To: <566413.patch.38220de882e5@nixpkgs.nixlore.dev>
References: <566413@nixpkgs.nixlore.dev> <566413.patch.38220de882e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566413#discussion_r4115256740
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
> @@ -2,37 +2,82 @@
> [...]
> +      runHook preBuild
> +
> +      patchShebangs test/short-pgappname
> +      ruby test/prepare.rb schedule
> +      # the expected parallel plan depends on the planner's index size estimate
> +      sed -i '/declarative-partitioning\/builtin/d' schedule
> +      # fails intermittently
> +      sed -i '/function\/wal-apply\/delete$/d' schedule

These two fail repeatedly for PG14 on aarch64-darwin for me:

```
test index-scan/view-statistics/user-indexes/bitmapscan ... FAILED    26420 ms
test index-scan/view-statistics/user-indexes/indexscan ... FAILED    29249 ms
```

Have not looked at the logs closer than that.

Probably not worth too much doing something about it at this time, given that PG14 will be removed in a few months anyway.
