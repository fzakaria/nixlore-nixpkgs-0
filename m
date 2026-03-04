From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: 0-unstable-2025-01-21 -> 0-unstable-2026-02-21
Date: Wed, 04 Mar 2026 16:37:08 +0000
Message-ID: <495323.c3998712155@nixpkgs.nixlore.dev>
In-Reply-To: <495323@nixpkgs.nixlore.dev>
References: <495323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495323#issuecomment-3998712155
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage ok I tracked down the hash mismatch to /nix/store paths in the deps tarballs. Because you build via nixpkgs-review, it merges in master prior to building which can result in hash variations for things that end up in the deps tarball. On the one hand, it could be argued that this is not technically a bug: the output does change as a function of inputs. OTOH, it is brittle and inconvenient since these hashes can change frequently.

I explored a number of workarounds, including setting up a "fake" nix store with stable file paths and symlinks to the real /nix/store, but in the end I found that the simplest option was just to replace all /nix/store paths with a fake hash value. It turns out that this mostly does not break anything. Only some minor patchelf-ing is required for a python binary in the end.

Another development is that upstream changes broke aarch64-darwin and aarch64-linux builds (https://github.com/openxla/xla/issues/38673). As maintainer, these platforms are not a priority for me. If at some point others would like to fix these issues upstream and then re-enable the build I would be amenable to that, but I am not interested in blocking updates on these platforms.

There was also some interesting Python workarounds necessary, but I'll leave the rest of the commentary in the code.

Anyways, it should be working now as of https://github.com/NixOS/nixpkgs/pull/495323/commits/ea049e07706c85ecc8a05c6f00431f7740f893b7. Lmk wyt!
