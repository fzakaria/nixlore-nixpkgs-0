From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Mon, 18 Aug 2025 18:50:33 +0000
Message-ID: <432957.c3198031843@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#issuecomment-3198031843
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped onto the tip of `nixos-unstable-small`.

The following packages seem to be important use cases of `buildEnv` (check if the layout is unchanged):
- [X] `lua.buildEnv`
- [ ] `octave.buildEnv`
- [X] `python3.buildEnv`
- [ ] `texlive.schemes`

And here are some potentially-related tests (check after successful build):
- [ ] `lua.tests`
- [ ] `octavePackages.io.tests.testOctaveBuildEnv`
- [ ] `python3.tests`
- [ ] `tests.texlive`

I compared the layout of `lua.buildEnv` and `python3.buildEnv` before and after these changes, and found that the layout stays unchanged.

Here is the command I use to compare them (inside nixpkgs, checking out this feature branch.):
```bash
diff -u \
  <(nix build --no-link --print-out-paths -f "$(nix eval --raw .?ref=origin/nixos-unstable-small#path)" python3.buildEnv \
    | xargs -I{} nix run .?ref=origin/nixos-unstable-small#tree -- -a {}) \
  <(nix build --no-link --print-out-paths -L -f . python3.buildEnv \
    | xargs -I{} nix run .?ref=origin/nixos-unstable-small#tree -- -a {})
```
It can also compare package sets:
```bash
diff -u \
  <(nix build --no-link --print-out-paths -f "$(nix eval --raw .?ref=origin/nixos-unstable-small#path)" texlive.schemes \
    | xargs -I{} nix run .?ref=origin/nixos-unstable-small#tree -- -a {}) \
  <(nix build --no-link --print-out-paths -L -f . texlive.schemes \
    | xargs -I{} nix run .?ref=origin/nixos-unstable-small#tree -- -a {})
```
@Ch1keen @GaetanLepage Could you help build some of these packages?
