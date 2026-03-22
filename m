From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ardour: add aarch64-darwin support
Date: Sun, 22 Mar 2026 07:33:11 +0000
Message-ID: <502132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502132
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- keep the existing Linux recipe intact
- add an `aarch64-darwin` packaging path for Ardour 9.2
- use the Ardour-pinned LV2/libwebsockets/vamp/aubio stack on Darwin and repackage the install tree into a relocatable runtime

## Testing
- `nix eval --impure --raw --expr ... pkgs.ardour.version`
- `nix show-derivation --impure --expr ... in pkgs.ardour`
- `nix build --impure --dry-run --no-link --expr ... in pkgs.ardour`
- `nix build --impure --no-link --expr ... in pkgs.ardour`

The full local build was started on `aarch64-darwin` and reached `ardour-unwrapped`; this PR is marked as draft while that validation is still being finished.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/502132
base-commit: a67d78afdf53044e6c04d27331f0b970e3d7e2b5
