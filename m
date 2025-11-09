From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Sun, 09 Nov 2025 19:07:47 +0000
Message-ID: <460095.c3508691888@nixpkgs.nixlore.dev>
In-Reply-To: <460095@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#issuecomment-3508691888
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My aversion to using `buildPgrxExtension` stems from it denoting the package as broken on macOS, which makes it basically unusable in dev shells.

That's because Nix is fundamentally broken there - it doesn't clean up System V shared memory segments, so you can't start `initdb` / `postgres` in the builder on darwin\*. Right now, you are up for a world of strange build failures in CI that this package will eventually produce. We won't merge it like this.

There has been a fix to Nix merged recently, within the last few days. This fix will make it *to hydra* first, before we can unbreak these things again.

\* Edit, to be clear: setting up a database and running postgres is what `cargo-pgrx` needs at *build time*.
