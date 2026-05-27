From: "alain-san" <alain-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich: plugin wasmPath persists a Nix store path in the DB, breaking immich-core after upgrade
Date: Wed, 27 May 2026 17:46:52 +0000
Message-ID: <524881.c4557106361@nixpkgs.nixlore.dev>
In-Reply-To: <524881@nixpkgs.nixlore.dev>
References: <524881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524881#issuecomment-4557106361
X-GitHub-Login: alain-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this so quickly!

  Agreed that refreshing `plugin.wasmPath` from the module is fragile — it only covers plugins the module knows about, and `immich-core` is bundled inside the package, so the module shouldn't have to special-case it.

Patching Immich to load bundled plugins from a configurable path (e.g. relative to the running package, or via an env var the module sets) sounds like the cleanest fix — the `manifest.json` already references the wasm relatively (`"wasm": { "path": "dist/plugin.wasm" }`), so only the base directory needs to be resolved at runtime instead of being frozen in the DB.

  Regarding what refreshes `wasmPath`: I don't know of anything that does today — that's really the core of the bug. In my case `updatedAt` is still the original install date (2026-02-20), untouched across the 2.5.6 → 2.7.5 upgrade, even though the package's store path changed and the old one was garbage-collected. I haven't found any UI/API action that rewrites it either: the plugin API in 2.7.5 only exposes read routes (`GET /api/plugins`, `/api/plugins/:id`, `/api/plugins/triggers`), no write/reload endpoint. So as far as I can tell the path is written once at first plugin registration and never reconciled afterwards.
