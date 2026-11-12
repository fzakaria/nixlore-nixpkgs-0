From: "yasunori0418" <yasunori0418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: Fix build failing to find libgit2
Date: Thu, 12 Nov 2026 13:40:06 +0000
Message-ID: <585611.r5875407337@nixpkgs.nixlore.dev>
In-Reply-To: <585611@nixpkgs.nixlore.dev>
References: <585611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585611#pullrequestreview-5875407337
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reproduced the same failure on x86_64-linux (nixos-unstable, `9ac0edc`). It started when #537108 made `cargoSetupHook` export `LIBGIT2_NO_VENDOR=1`.

I applied the same change through an overlay, and then:

- `clipcat` builds, including the check phase.
- All four binaries (`clipcatd`, `clipcatctl`, `clipcat-menu`, `clipcat-notify`) are installed. `clipcatd --version` and `clipcatctl --version` both work.
- `nix-store -q --references` lists no libgit2. It is needed at build time only.

> I have no idea why build process require libgit2

Every binary crate has `shadow-rs` 2.0 in `[build-dependencies]`. `shadow-rs` depends on `git2`, and `git2` brings in `libgit2-sys`. Only the build scripts use libgit2, so the linker leaves it out of the final binaries. Upstream's own devshell already puts `pkg-config` and `libgit2` in `buildInputs` for the same reason.

This should also close the `clipcat` item in #570939.

@xrelkd @Bot-wxt1221 Could you take a look as the package maintainers? `clipcat` has been failing to build on nixos-unstable since #537108 landed. This one-line-scope fix gets it building again. If it looks good to you, you can merge it via `@NixOS/nixpkgs-merge-bot merge`, since the package lives under `pkgs/by-name`.

Reviewed-by: yasunori0418 <yasunori0418@users.noreply.github.com>
