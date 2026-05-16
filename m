From: "anglesideangle" <anglesideangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Repart ISO Output for Systemd 261
Date: Sat, 16 May 2026 21:02:13 +0000
Message-ID: <521093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521093
X-GitHub-Login: anglesideangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With systemd/systemd#41260, `systemd-repart` now supports creating [el torito](https://wiki.osdev.org/El-Torito) boot catalogs, meaning it can be used to create bootable ISOs from images configured with `image.repart` options.

Since nixos already has support for `image.repart` options and the `system.build.image` output, it would be useful to support the creation of ISOs from repart config via `system.build.isoImage` or similar. A use-case here is for installers similar to the one in gnome os, where you have an ISO image with `usr` and `usr-verity` partitions that uses repart to install to a host with A/B updating (and identical usr-A, usr-verity-A partitions to the installer) via `CopyBlocks`.

[Here's](https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/master/elements/gnomeos/live-image.bst?ref_type=heads#L82) its use in gnome os for reference.

A possible concern is that nixos already has tools for building a `system.build.isoImage` output from the `iso-image` module using xorriso. The aforementioned benefit of additionally supporting repart for iso output is that users can use a single set of definitions for installing repart images to a host. Given that both the repart and iso-image modules are opt in (i.e. only evaluated if you explicitly import them), unexpected conflicts shouldn't be a problem, but it may be useful to name the repart iso output something other than `system.build.isoImage` to avoid confusion.

I would be happy to implement this when systemd 261 is released, if it is desired.

cc @nikstur @WilliButz 

**I assert that this issue is relevant for Nixpkgs**
- I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22).
- I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521093
