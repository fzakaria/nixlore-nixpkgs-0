From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Fri, 16 Oct 2026 20:14:42 +0000
Message-ID: <569968.c6223860928@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-6223860928
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would a build step to generate cas-loader.mjs.inc before the Cargo build be possible/unblock newer pnpm releases?

The main blocker is that we would need to run pnpm (v12) to be able to build these versions causing something of a dependency loop.

Perhaps we can use 12.9.0 as a "bootstrap" version as this one does not require pnpm to build. But that means we will need this version *forever* even when security vulnerabilities are discovered in the future.
