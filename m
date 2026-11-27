From: "hnkNkm" <hnkNkm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mojo: init at unstable-2026-08-21
Date: Fri, 27 Nov 2026 14:23:11 +0000
Message-ID: <557600.c7220716746@nixpkgs.nixlore.dev>
In-Reply-To: <557600@nixpkgs.nixlore.dev>
References: <557600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557600#issuecomment-7220716746
X-GitHub-Login: hnkNkm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dmfrpro Quick follow-up after looking more closely at the license and current upstream tree—I need to walk back my previous comment about adding MAX to this PR:

1. **MAX support**: The MAX graph compiler (`GraphCompiler/`), runtime (`MLRT/`), and hardware plugins (`Target/`) are now public in `modular/modular` (merged in `d0462d003e`, 2026-10-22), but they are under the **MAX License** (`Licenses/MAX_LICENSE`), which is source-available rather than OSI open source. For example, it only allows redistribution in object-code form, forbids publishing modified source outside a contribution fork of Modular's repo, restricts AI-assisted reimplementation, and requires commercial hosted services to display the "Modular Accelerated" mark with Modular's prior written approval.
   - That makes MAX `unfree` in nixpkgs. Bundling it into `pkgs.mojo` would turn this package unfree, take it out of Hydra binary caching (which matters a lot for a ~3.5h+ source build), and overlap with the already-merged `mojo-bin` (#559250) instead of keeping the `mojo` (free, source-built) vs. `mojo-bin` (unfree, official wheels with MAX/GPU) split.
   - On commits after the MAX source drop, `//Mojo:mojo` itself links MAX-licensed `MLRT` code and ships NVIDIA's `libnvptxcompiler` in its runfiles, so even a plain version bump past `d0462d003e` would make `mojo` unfree. No release tag contains the MAX sources yet (`mojo/v1.2.0` / `max/v26.7.0` predates them).
   - So I'd like to keep this PR scoped to the free, CPU-only `pkgs.mojo`. Adding MAX to a free package would depend on Modular changing the license terms, and any unfree source-built MAX package would be out of scope here.

2. **`mojoPackages` / `mojo.withPackages`**: This looks feasible on top of the import paths the wrapper already sets, but precompiled `.mojoc` artifacts are tightly coupled to the compiler version, and there are no packaged Mojo libraries in nixpkgs yet. To keep this initial PR reviewable—and so the interface can be coordinated consistently with `mojo-bin`—I'd like to leave `mojoPackages` / `withPackages` out of this PR and revisit it separately after `mojo` lands.

cc @samuela for visibility.
