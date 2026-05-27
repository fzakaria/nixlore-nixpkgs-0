From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: plugin wasmPath persists a Nix store path in the DB, breaking immich-core after upgrade
Date: Wed, 27 May 2026 17:31:44 +0000
Message-ID: <524881.c4556983219@nixpkgs.nixlore.dev>
In-Reply-To: <524881@nixpkgs.nixlore.dev>
References: <524881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524881#issuecomment-4556983219
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * the NixOS module / Immich should refresh `plugin.wasmPath` to the running package's path on startup

That would only work with plugins the NixOS module is aware of so I think this is not the right solution.

> the path stored should be stable across rebuilds (not a raw, GC-able store path).

This sounds better. Maybe we should read the plugins from `/run/current-system/sw/lib/node_modules`?
But it's probably best if we patch Immich to load plugins from a configurable path rather than one specified in the database.
