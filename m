From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Tue, 26 May 2026 11:29:03 +0000
Message-ID: <498938.c4543813916@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#issuecomment-4543813916
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't actually work yet because `runCommandLocal` -> `runCommandWith` uses `passAsFile` internally to pass `buildCommand`, so if we enable `structuredAttrs` here it breaks.

See e.g. `nix-build -A tests.writers.wrapping.bash`.

Not sure how/if we can do this migration incrementally and I don't have much bandwidth for nixpkgs at the moment.
