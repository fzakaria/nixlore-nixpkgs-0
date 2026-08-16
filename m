From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: use the -baseline upstream build for older CPUs without AVX2
Date: Sun, 16 Aug 2026 21:18:12 +0000
Message-ID: <547108.c5309720472@nixpkgs.nixlore.dev>
In-Reply-To: <547108@nixpkgs.nixlore.dev>
References: <547108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547108#issuecomment-5309720472
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Real-hardware datapoint for this PR (its checklist notes it was built but not tested on a non-AVX2 CPU):

I applied this change locally, rebuilt `pkgs.opencode` **from source** against the baseline bun, and ran the result on an Intel Xeon E3-1220 V2 (Ivy Bridge, no AVX2/BMI2 — the exact CPU class where stock bun/opencode SIGILLs):

- `opencode --version` → `1.18.18`, exit 0
- `opencode models` (exercises V8 JSON parsing — this is where stock opencode trapped on `SHLX`, a BMI2 instruction) → exit 0, no kernel traps

So the fix is **transitive**: nixpkgs builds opencode from source, and the sandboxed `bun build --compile` reuses the local bun runtime (no network in the sandbox), so a baseline bun produces a baseline opencode. This PR therefore fixes not just bun itself but every bun-compiled package.

Closing my #553390 in favor of this — thanks @SuperSandro2000.
