From: "axiomwtf" <axiomwtf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] simplepkg: init at 0.1.0
Date: Sat, 22 Aug 2026 01:12:02 +0000
Message-ID: <555243.c5376981137@nixpkgs.nixlore.dev>
In-Reply-To: <555243@nixpkgs.nixlore.dev>
References: <555243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555243#issuecomment-5376981137
X-GitHub-Login: axiomwtf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: added `strictDeps = true;` and `__structuredAttrs = true;` per nixpkgs-vet's NPV-164/NPV-166 checks, and added a native `bin/pkg` wrapper so `pkg` works directly in bash and zsh — not just fish.

Previously the fish function was only reachable via `share/fish/vendor_functions.d`, meaning `pkg` was effectively fish-exclusive for anyone not running fish as their default shell. `$out/bin/pkg` is now a real executable (wrapped via `makeWrapper` to guarantee `fish` is resolvable on `PATH` at runtime), so it works the same way any other Nix-installed CLI does regardless of the user's shell — no manual sourcing, no shell-specific config required.

Re-ran locally after these changes:
- `nix build .#simplepkg` — builds clean
- `nix run nixpkgs#nixpkgs-vet -- --base <master> .` — passes
- `./result/bin/pkg` — confirmed reachable and executes correctly from a plain shell (previously only worked from within a fish session)

Will re-run `nixpkgs-review` and a full `pkg list` functional test against a real `packages.nix` before this is ready for final review, since the derivation changed meaningfully from the initial submission.
