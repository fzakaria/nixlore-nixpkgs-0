From: "lair001" <lair001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Wed, 09 Dec 2026 16:38:55 +0000
Message-ID: <564975.c7558522061@nixpkgs.nixlore.dev>
In-Reply-To: <564975@nixpkgs.nixlore.dev>
References: <564975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975#issuecomment-7558522061
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. I've folded it in. This PR now also has `theme-forge-nebular-fusion: init at 0.8.0` (`973cb2e`). That's a fast-forward: its parent is the previous head, `b3b616f`, so the three CLI commits you approved haven't changed. I'm closing #599573.

Each commit still builds on its own. The app's commit only adds `pkgs/by-name/th/theme-forge-nebular-fusion/`, and it uses the three packages exactly as they are. At `973cb2e`, the app and its `passthru.tests.smoke` built on x86_64-linux and aarch64-linux with `sandbox = true` (run 48166228329), and on aarch64-darwin.

Two things in the app's commit need a look of their own:
- **Patched Node pin.** Upstream pins the official Node.js 22.23.4 binary as the app's embedded runtime. `postPatch` rebinds that pin (version, V8, executable SHA-256 and size) to the `nodejs_22` used for the build. I've asked upstream to accept the build's own Node in nix-source mode (Knowledge-Forge-AI/theme-forge-nebular-fusion#22), which would remove this patch.
- **Bytes kept as built.** The app checks its sidecar runtime and every payload file against SHA-256 digests compiled into the binary. The package therefore sets `dontStrip`, `dontPatchELF`, `dontPatchShebangs` and `dontWrapGApps`. On Linux, only the GUI executable is wrapped.
