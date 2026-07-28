From: "mmclinton" <mmclinton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-mic: init at 0.8.0
Date: Tue, 28 Jul 2026 22:03:54 +0000
Message-ID: <540834.c5110158997@nixpkgs.nixlore.dev>
In-Reply-To: <540834@nixpkgs.nixlore.dev>
References: <540834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540834#issuecomment-5110158997
X-GitHub-Login: mmclinton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi SuperSandro2000,
> 
> Both points are addressed in the current revision:
> 
> * `LD_LIBRARY_PATH` now carries only the six libraries winit actually dlopens (`libxkbcommon`, `wayland`, and the four X11 libs). `fontconfig` and `pipewire` resolve through RUNPATH and are just `buildInputs`; `freetype` was unused and is gone. The daemon links nothing beyond `libpipewire` and execs no external tools, so its wrapper was dropped entirely.
> * Switched to `rustPlatform.bindgenHook`, which replaces the manual `clang` + `LIBCLANG_PATH` setup.
> 
> I've also bumped this to 0.6.2, a patch release of robustness fixes since 0.6.1. Changelog: https://codeberg.org/mmc/spectral/src/tag/v0.6.2/CHANGELOG.md.
> 
> Thanks again for the review.

Retargeted at 0.7.0, which I tagged today. Relevant to your earlier notes on trimming this down: the app no longer bundles a font, so `makeFontsConf` and `jetbrains-mono` are both gone and `wrapProgram` is now just the `LD_LIBRARY_PATH` prefix for the winit dlopen set. `src.hash` and `cargoHash` are both updated; rebased on master, vet and version check pass.
