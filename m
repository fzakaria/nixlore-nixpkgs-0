From: "9bingyin" <9bingyin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Mon, 24 Aug 2026 08:59:33 +0000
Message-ID: <519796.c5392947107@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-5392947107
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems that #555390 comes to the same failure as this one: `anytype`, `kilo`, and `cyberstrike` always fail.

`anytype` fails with a hash mismatch in the fixed-output derivation for `node_modules`. It expects `sha256-i2GPGi7LgIy8y+//rR0H+vX+bc/v2NKd7xGLargd044=` but `Bun 1.4` produces `sha256-AyP0JDVQFicf/BE2AdZL4IhK6Tm0qJlf23MfqObZO00=`.

`kilo` fails when it runs `vite`. The file starts with `#!/usr/bin/env node` and `node` is not in the build inputs, so it says `bad interpreter: No such file or directory` and exits with `126`.

`cyberstrike` builds on `x86_64` but fails on `aarch64`. On `aarch64 Linux` it is `Could not resolve: "@opentui/core-linux-arm64/index.ts"` and on `aarch64 Darwin` the same for `@opentui/core-darwin-arm64`. The cached `node_modules` only has the
 `x64` variant.

`anytype` and `cyberstrike` both look like `Bun 1.4` behavior changes, `kilo` looks like the package itself was already broken.
