From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Wed, 10 Jun 2026 14:15:19 +0000
Message-ID: <498938.c4671183512@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#issuecomment-4671183512
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduced the scope of this PR to only change `makeScriptWriter` - `writeNginxConfig` was already sorted in https://github.com/NixOS/nixpkgs/pull/525952 and I can do `makeBinWriter` in another PR later. Hopefully this makes this a bit easier to review.

I've been able to run `nix-build -A tests.writers` with this PR stacked on master instead of staging. This showed me the need to change the `makeWrapperArgs` bit (guile test would fail otherwise).

`$contentPath` is not used in nixpkgs in the context of `makeScriptWriter` (only `makeBinWriter`), so the addition that handles that could conceivably be left out.
