From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Thu, 10 Sep 2026 14:26:41 +0000
Message-ID: <561044.c5620285470@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#issuecomment-5620285470
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does zitadel-login really need to duplicate most of the other package?

No, not most of it, and the reason the description gives is weaker than it reads: `pkgs/by-name` only rules out referring to *files* outside the package directory, not to attributes of another package, and `zitadel-login` already takes `src` and `version` from `zitadel`.

Of what `zitadel-login/javascript.nix` duplicates, two parts are genuinely the same thing and one is not. `protoImage` is identical down to its hash, and `protoPackageGenerated` builds byte-identical output in both packages. `pnpmDeps` differs: the console needs `@zitadel/console` out of the lockfile and the login app needs `@zitadel/login`, so the two stores and their hashes differ (952 MiB and 1.1 GiB).

I see two ways to go and would rather you pick:

1. `zitadel` exposes `protoImage` and `protoPackageGenerated` through `passthru`, and `zitadel-login` takes them from there and keeps only its own `pnpmDeps`, inline in `package.nix`. Its `javascript.nix` goes away. Building `zitadel-login` from source then builds zitadel's protobuf-es package with zitadel's pnpm store, but still neither the Go binary nor the console.
2. As above, plus a single `pnpmDeps` for all four workspaces, owned by `zitadel` and shared. That is one hash to update per bump instead of two, at the cost of every source build fetching a larger store: 1.4 GiB instead of 952 MiB or 1.1 GiB.

Either way the paragraph about disjoint closures gets rewritten to say exactly what is shared and what is not.
