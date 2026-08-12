From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: enable structuredAttrs for libc, move env variable into env for patchelf
Date: Wed, 12 Aug 2026 13:07:24 +0000
Message-ID: <551835.c5267222679@nixpkgs.nixlore.dev>
In-Reply-To: <551835@nixpkgs.nixlore.dev>
References: <551835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551835#issuecomment-5267222679
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be neat in principle I think.

My current goal is (slowly) moving towards enabling `structuredAttrsByDefault` (and `strictDepsByDefault`), by migrating some vital packages from the bottom up. Since applying `config.structuredAttrsByDefault` is handled in `pkgs/stdenv/generic/make-derivation.nix` I think that anything "below" `mkDerviation` (like the `derivation` and  `derivationWithMeta` that are used in bootstrap) would not be affected by that? So I think it's not strictly necessary from that point of view.

Also, most of the bootstrap is too low-level to care about `strictDeps` at all, right?
