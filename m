From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_textsearch: 1.5.1 -> 1.6.0
Date: Mon, 23 Nov 2026 18:00:22 +0000
Message-ID: <592204.c7109505106@nixpkgs.nixlore.dev>
In-Reply-To: <592204@nixpkgs.nixlore.dev>
References: <592204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592204#issuecomment-7109505106
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther the release notes mentions this:

---

Upgrading
After installing the new library and restarting PostgreSQL, run in each database:

```sql
ALTER EXTENSION pg_textsearch UPDATE TO '1.6.0';
```

There is no index-format change from 1.5.1. However, indexes affected by the earlier parallel-build/HOT or interrupted-VACUUM bugs require REINDEX; upgrading alone does not repair existing damage. See the [upgrade guide](https://github.com/timescale/pg_textsearch/blob/v1.6.0/UPGRADING.md).

---

What is the policy on these types of changes? I would assume that the databases will work fine even if this command hasn't been executed on a database (~~I can double check this~~ yes, they do), but regardless; does that mean we lock it to a `system.stateVersion`? Or what is the general practice here?
