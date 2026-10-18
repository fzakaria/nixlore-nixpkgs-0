From: "kahlstrm" <kahlstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Sun, 18 Oct 2026 10:40:33 +0000
Message-ID: <555814.c6248861393@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#issuecomment-6248861393
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the split. A few notes on `51f7cd2`:

- The description mentions `pnpm deploy`, but `t3code-cli` still copies the whole workspace `node_modules` and runs `build:desktop`, so it builds the desktop app and ships every workspace's build tooling. For 0.1.0, that tree minus the desktop app is ~1.6 GiB and ~114k files, plus another ~114k from the `symlinkJoin` wrapper.
- The server bundle inlines everything except what upstream's `selectCliRuntimeExternalDependencies` (`scripts/lib/cli-external-packages.ts`) selects. Running that function on the source at build time and copying `apps/server/dist` plus the pnpm closure of the selected packages gave me 287 MiB and ~7k files, with no list to maintain. `t3 serve` works in normal use (pairing, terminals, Claude sessions). That's close to upstream's own `@t3code/t3-linux-x64` (288 MiB, 4.6k files).
- Using `makeWrapper` for `bin/t3` instead of `symlinkJoin` would avoid doubling the file count.

Happy to open a PR against your branch with this approach if that's useful.

_This comment was drafted with AI assistance (Claude Code); I reviewed the findings and tested the lean server myself._
