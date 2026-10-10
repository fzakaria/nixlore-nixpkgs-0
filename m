From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: authelia: build error due to hash mismatch
Date: Sat, 10 Oct 2026 19:51:51 +0000
Message-ID: <571789.c6101543635@nixpkgs.nixlore.dev>
In-Reply-To: <571789@nixpkgs.nixlore.dev>
References: <571789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571789#issuecomment-6101543635
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for `fetchPnpmDeps` we are using `pnpm install --force` to install all optional dependencies. The alternative is to use [`supportedArchitectures`](https://pnpm.io/settings/dependency-resolution#supportedarchitectures) to select the exact systems and CPU architectures you want. We could expose this instead of fetching everything if defined.
