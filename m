From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Wed, 09 Sep 2026 16:11:56 +0000
Message-ID: <507455.c5605008556@nixpkgs.nixlore.dev>
In-Reply-To: <507455@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#issuecomment-5605008556
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As we vendor in all emitted patches after applying that script, it should be possible to see if this causes any change on the other four callsites, no? If it does not cause any meaningful changes, ...

Just to clarify, the generated outputs will necessarily differ. Both semantic patches match the same constructor patterns, so the patched locations stay the same. But each replacement body will be different because default-first adds an explicit default source lookup plus a fallback branch. Comparing the .cocci files is enough to establish that difference.

The difference is precedence. Hardcoded-first always resolves the requested schema ID from the package path and keeps the default source only as the parent for referenced schemas. Default-first resolves the requested ID from the default source when present and uses the package path only when that lookup fails. The latter therefore respects runtime definitions and overrides for the patched IDs, while the former pins those IDs to the package and avoids shadowing by a stale or structurally different ambient schema[^1].

I see policy first and regeneration second here. Regeneration is required after the decision to prove that the chosen transformation applies and builds for all four packages, but the regenerated diffs themselves are the result of that decision rather than the decision procedure.

[^1]: This can be a real concern after a package update without restarting the session.
