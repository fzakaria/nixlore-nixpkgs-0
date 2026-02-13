From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turingdb: init at 1.20
Date: Fri, 13 Feb 2026 11:06:19 +0000
Message-ID: <485369.rc2803655475@nixpkgs.nixlore.dev>
In-Reply-To: <485369.rc2803477075@nixpkgs.nixlore.dev>
References: <485369@nixpkgs.nixlore.dev> <485369.rc2803477075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485369#discussion_r2803655475
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingdb/package.nix b/pkgs/by-name/tu/turingdb/package.nix

Thanks for the clarification, and I really appreciate the constructive tone.

When I mentioned “download”, I was referring more broadly to the project building its **own** bundled copies of dependencies via `dependencies.sh`, even if the sources are already present as tarballs or submodules. From a Nix perspective, that pattern is very close to **vendoring**, since the project effectively controls and builds its own dependency stack internally.

I am definitely in favour of aligning as closely as possible with the Nix approach, which in substance is:

1. Don’t assume anything from the host environment
2. Declare dependencies explicitly, one by one
3. Avoid vendoring unless there is a strong and well-justified reason, and document it

In Nix, dependencies are expected to come from `NixOS/nixpkgs` and be defined declaratively in the derivation. This gives us reproducibility, composability, and shared caching across the ecosystem.

Regarding version mismatches: yes, that can absolutely be a real concern. `NixOS/nixpkgs` (especially `master` branch) generally tracks reasonably up-to-date versions, but they may differ from what upstream expects. When strict version pinning is required, there are several mechanisms available (overrides, custom package definitions, overlays, or even packaging a specific fork if necessary).

In other words, if a custom fork (e.g. your modified version of `minio`) is required, the “Nix way” would be to override the existing `minio` package with your patches, or eventually package it and make it available **only** for `turingdb` (e.g., via a `callPackage` in the `turingdb` derivation)

I completely understand that switching from the current `dependencies.sh` workflow to pulling from nixpkgs may require some experimentation. I agree that the best next step is probably to try replacing parts incrementally and see what breaks (if anything), then adjust accordingly.

Ultimately, I think we share the same goal: keeping the build correct while making it more aligned with Nix’s model and ecosystem. I guess this can also be beneficial to upstream, there's nothing worse in software engineering than having to maintain a fork.

Happy to iterate on this together!
