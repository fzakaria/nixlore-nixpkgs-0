From: "jonocodes" <jonocodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: add baseline (x86-64-v2) variant for pre-Haswell CPUs
Date: Sun, 16 Aug 2026 21:18:22 +0000
Message-ID: <553390.c5309721069@nixpkgs.nixlore.dev>
In-Reply-To: <553390@nixpkgs.nixlore.dev>
References: <553390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553390#issuecomment-5309721069
X-GitHub-Login: jonocodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed — closing in favor of #547108. You're right on both counts: the separate baseline derivation would drift from `package.nix` on every bump, and #547108 is the more general fix.

I confirmed it actually resolves opencode: applied #547108 locally, rebuilt `pkgs.opencode` from source, and ran the result on a real Ivy Bridge Xeon (E3-1220 V2, no AVX2/BMI2) — `--version` and `models` both exit 0, no SIGILL. Since the sandboxed `bun build --compile` reuses the local bun runtime, a baseline bun yields a baseline opencode. Full datapoint on #547108. Thanks!
