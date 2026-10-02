From: "plasmagoat" <plasmagoat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: outline: src postFetch patch substitutes yarn-berry_4.lockfileVersion inside a fixed-output derivation, broken since the 4.18 bump
Date: Fri, 02 Oct 2026 10:24:23 +0000
Message-ID: <569393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569393
X-GitHub-Login: plasmagoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

outline's `src` is a `fetchFromGitHub` with a `postFetch` that applies `yarn-fix.patch` after substituting `yarn-berry_4.lockfileVersion` into it. The patch content is therefore an input to a fixed-output derivation: when the yarn-berry 4.14.1 -> 4.18.0 bump reached master through the staging merge, the substituted patch changed under the recorded `hash = "sha256-msFMfjNkpXaJisbTpJMQowyD0KZ5zfvSgTutEeLp9Vk="`, and the source derivation stopped building:

```
unpacking source archive /build/download.tar.gz
patching file .yarnrc.yml
Hunk #1 FAILED at 12.
1 out of 1 hunk FAILED -- saving rejects to file .yarnrc.yml.rej
```

Reproduce with `nix build github:nixos/nixpkgs/c59305bab2065cfecc4944690d9eedbb56f3a9fa#outline.src` (current nixos-unstable at the time of writing). The upstream v1.10.1 tag is unchanged (original signed tag object from 2026-09-09), so this is not an upstream retag; the FOD's effective inputs moved while its hash stayed.

The package comment says the patch can go once outline is on Yarn 4.15+, so the fix is either adapting the patch and hash to the current yarn-berry_4 or bumping outline past the need for it. Longer term, substituting a changing value into a patch applied inside a FOD will break again on every yarn-berry bump; applying the patch outside the FOD (e.g. in postPatch) would keep the source hash stable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569393
