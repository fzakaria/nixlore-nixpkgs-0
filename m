From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.documentdb{,_distributed}: init at 0.108-0-unstable-2025-08-27
Date: Fri, 29 Aug 2025 12:56:35 +0000
Message-ID: <436566.c3236954410@nixpkgs.nixlore.dev>
In-Reply-To: <436566@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566#issuecomment-3236954410
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've added the capability to define `requiredExtensions` as a list of strings which are used to identify packages.
(I've left a trace in there you can uncomment for testing and then comment out the other `postgres`)

An alternative option would be a function like `requiredExtensions = pg: [ pg.citus pg.pg_cron ];` and may have some benefits.

One of the packages uses `buildEnv` and could be a bit tricky to add `requiredExtensions` to. (That's the cause of the current eval failure)

I was also considering setting a `suggestedPreloadLibraries` or something we could use to produce an overall `shared_preload_libraries`.
It'd probably need some ordering since `pg_documentdb_distributed` should apparently go "directly after `citus`" according to their docs.

---

There's also the concern of `documentdb_distributed` needing an extra dependency to normal `documentdb`. Rather than rebuilding the whole thing just to add "citus" to a list I thought about just linking to `documentdb` but open to suggestions.

I was also playing with a `runCommand` alternative that offers `finalAttrs` to allow for `inherit (finalAttrs) finalPackage;`

One other option is to maybe move `documentdb_distributed` stuff from `documentdb` into a separate output and `symlinkJoin`.
