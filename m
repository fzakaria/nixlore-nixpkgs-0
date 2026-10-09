From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPnpmDeps: fetch all deps on pnpm 12.7+
Date: Fri, 09 Oct 2026 18:15:47 +0000
Message-ID: <572207.c6086676474@nixpkgs.nixlore.dev>
In-Reply-To: <572207@nixpkgs.nixlore.dev>
References: <572207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572207#issuecomment-6086676474
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bash-language-server`'s `pnpmDeps` hash was computed on 12.9.0 in 9c09ebfe66f9, so it's the platform-filtered one and needs regenerating.

This will also need a 26.05 backport, since it got the same pnpm bump.

The `authelia-deps` test is also heavy for a fetcher test. A small lockfile in `pkgs/test/pnpm` with a single optional dependency for a platform nixpkgs doesn't build on would catch the same regression on every builder at a fraction of the cost.
