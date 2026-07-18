From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Sat, 18 Jul 2026 13:50:46 +0000
Message-ID: <470797.r4726504706@nixpkgs.nixlore.dev>
In-Reply-To: <470797@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#pullrequestreview-4726504706
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I verified that speechd compiles with `__structuredAttrs = true` and `strictDeps = true`.

I build these native builds
```bash
nix build .#speechd
nix build .#speechd-minimal
nix build --impure --expr '(import <nixpkgs> {}).speechd.override { libsOnly = true; }'
```
I also build one consumer
```bash
nix build .#orca
```
I build speech with a cross build to check that `strictDeps` actually enforced, build platform ≠ host platform
```zsh
nix build .#pkgsCross.gnu64.speechd
```
I build the version test
```bash
# passes on the default build
nix build .#speechd.tests.version

# correctly omitted/guarded under libsOnly, since `bin` is stripped in postInstall
nix build --impure --expr '((import ./. {}).speechd.override { libsOnly = true; }).tests.version'
```
