From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sun, 10 Aug 2025 10:36:48 +0000
Message-ID: <428076.c3172534420@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3172534420
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we setting `eval-system`? Nixpkgs can be called purely and I'd say any place that uses `builtins.currentSystem` instead of the appropriate `localSystem`/`crossSystem`/`*Platform` is arguably a bug.

IIUC the dependency on `builtins.currentSystem` is in the `top-level/release*` code, not actual Nixpkgs. `--eval-system` was introduced here, for more context: #378922. It could still be a bug, sure, but from the perspective of CI it makes sense to *make sure* that we're evaluating the same thing *as if we were actually on that other platform*. The Eval check is not primarily a check for purity, but for "does it eval on *that* platform".
