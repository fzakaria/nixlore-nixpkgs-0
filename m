From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/release-notes: mention `nixos-version` changes
Date: Thu, 15 Oct 2026 20:56:43 +0000
Message-ID: <574600.patch.660675c26a65@nixpkgs.nixlore.dev>
In-Reply-To: <574600@nixpkgs.nixlore.dev>
References: <574600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574600/commits/660675c26a658933a7ea7c08b1273e2d80804560
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference #567238.
---
 doc/release-notes/rl-2611.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ad11ae7c4a3b..4d8de0da1c57 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -227,6 +227,8 @@
 
 - `gh-actions-cache` has been removed since its functionality has been integrated directly into `gh` (`gh cache`). See [upstream readme](https://github.com/actions/gh-actions-cache).
 
+- `nixos-rebuild list-generations` now obtains generation metadata from each generation's `nixos-version --json` output. For generations built before this change, the kernel version is reported as `Unknown` and specialisations are listed as empty, even when specialisations are present.
+
 - The OCaml-based Xen Store Daemon has been split off the `xen` package, and is now present in the `ocamlPackages.oxenstored` package.
 
 - `requireFile` now sets `meta.license = lib.licenses.unfree` by default. Users of `requireFile`-based derivations that preserve this default will need to explicitly allow their evaluation as described in [](#sec-allow-unfree).
@@ -360,6 +362,8 @@
 
 - `mastodon` has been updated to 4.7. The [4.7.0 release notes](https://github.com/mastodon/mastodon/releases/tag/v4.7.0) mention some unusually long running migrations.
 
+- `nixos-version` now supports `--kernel-version` to show the configured kernel version and `--specialisations` to list specialisation names separated by spaces. Its `--json` output also includes this information when available.
+
 - Emacs loads the `early-default` library after `early-init.el`.
   Users can add `early-init.el` via `emacs.pkgs.withPackages`
   by packaging `early-init.el` into a library named `early-default`.
