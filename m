From: "gjabell" <gjabell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fixing repart-image with emulation / binfmt
Date: Mon, 12 Oct 2026 08:26:55 +0000
Message-ID: <573103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573103
X-GitHub-Login: gjabell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi folks!

I am building an image-based application for Raspberry Pi devices and ran into https://github.com/NixOS/nixpkgs/issues/311978. It occurs due to an issue in QEMU combined with the `unshare --map-root-user` call, and was previously fixed (https://github.com/NixOS/nixpkgs/pull/314890) and then reverted (https://github.com/NixOS/nixpkgs/pull/378579), as the fix caused issues when building BTRFS images.

Could an opt-out flag be added to `repart.nix` / `repart-image.nix` to skip the `unshare` call so that images can be built with emulation again? It's not always possible to run a patched QEMU version (i.e. in GitHub Actions), and the alternative is maintaining a `nixpkgs` fork just to reapply the reverted fix as there's not a nice way to overlay NixOS modules.

I'm happy to open a PR if this is an acceptable change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573103
