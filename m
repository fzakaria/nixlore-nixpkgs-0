From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: don't use the default problems handler in ci
Date: Fri, 19 Jun 2026 18:17:16 +0000
Message-ID: <533355.c4753847664@nixpkgs.nixlore.dev>
In-Reply-To: <533355@nixpkgs.nixlore.dev>
References: <533355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533355#issuecomment-4753847664
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. This "adds" 4418 packages that were previously not considered by CI's eval. Presumably due to things like `meta.broken`?

Missed the conditional for when we don't want to include broken packages in ci.

> 2. Addressing this only in Nixpkgs CI may not be enough. IIUC, we also need to update hydra, else `meta.problems` will be a channel blocker.

I don't see how unfree packages and broken packages and others don't block the channel either, so how would this be any diffrent?

> 3. How do we decide which "problems" should and shouldn't show up in CI? Currently this assumes _no_ problems should be seen by CI, however it's CI's job to find issues introduced by PRs; e.g. introducing a package that depends on something with "problems" might be something we want CI to detect.

If we want problem to be detected by ci we should add them like i did with broken here but unconditionally.
