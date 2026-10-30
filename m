From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Fri, 30 Oct 2026 19:32:25 +0000
Message-ID: <555814.c6531810754@nixpkgs.nixlore.dev>
In-Reply-To: <555814@nixpkgs.nixlore.dev>
References: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814#issuecomment-6531810754
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The server bundle inlines everything except what upstream's `selectCliRuntimeExternalDependencies` (`scripts/lib/cli-external-packages.ts`) selects. Running that function on the source at build time and copying `apps/server/dist` plus the pnpm closure of the selected packages gave me 287 MiB and ~7k files, with no list to maintain. `t3 serve` works in normal use (pairing, terminals, Claude sessions). That's close to upstream's own `@t3code/t3-linux-x64` (288 MiB, 4.6k files).

I've opened a draft follow-up for the smaller CLI runtime: [repparw/nixpkgs#2](https://github.com/repparw/nixpkgs/pull/2), stacked on this PR.

Native builds and runtime validation are still pending. **This does not need to block 555814** Once the split merges, I'll rebase the optimization onto `master` and submit it separately.

AI disclosure: drafted with ChatGPT (OpenAI GPT-6), reviewed before posting.
