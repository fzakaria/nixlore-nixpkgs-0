From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.configHook: prevent hard linking on file systems without clone support
Date: Wed, 30 Jul 2025 15:17:10 +0000
Message-ID: <429554.c3136801965@nixpkgs.nixlore.dev>
In-Reply-To: <429554@nixpkgs.nixlore.dev>
References: <429554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429554#issuecomment-3136801965
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to backport this?

Not necessarily, PNPM packages build on `release-25.05` because the breaking https://github.com/NixOS/nixpkgs/pull/414448 PR was not backported.

However if for any reason this bug manifests on stable, debugging it again wouldn't be fun, other than causing ~100-200 package rebuilds, backporting it should be safe. Since we backport all PNPM package updates, if we want to decrease the rebuilds we could bundle the backport of this PR with the next backport of a PNPM version bump.
