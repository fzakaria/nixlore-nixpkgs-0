From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Thu, 28 May 2026 11:54:41 +0000
Message-ID: <522703.c4563733545@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4563733545
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki Have you bisected? I don't think this PR is the reason for stale hashes, as the changes are gated behind a new fetcherVersion. I had the same thing happen on projects I packaged out-of-tree and the culprit is the upgrade from pnpm 10 to pnpm 11.

You can pass `pnpm = pnpm_10` to `fetchPnpmDeps` to fix this.
