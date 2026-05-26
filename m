From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeScriptWriter: use structuredAttrs instead of passAsFile, enable strictDeps
Date: Tue, 26 May 2026 17:11:19 +0000
Message-ID: <498938.c4546686812@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938#issuecomment-4546686812
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't actually work yet because `runCommandLocal` -> `runCommandWith` uses `passAsFile` internally to pass `buildCommand`, so if we enable `structuredAttrs` here it breaks.

That _shouldn't_ be an issue, because stdenv handles `buildCommandPath` → `buildCommand` gracefully. See https://github.com/NixOS/nixpkgs/blob/bb9471dc1470de8661071e26ee20c5be364f31d8/pkgs/stdenv/generic/setup.sh#L1797-L1804

Anecdotally, I've been using `__structuredAttrs` with `runCommand` (etc) without issue for a while now.
