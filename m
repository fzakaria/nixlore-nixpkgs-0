From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpm{,-unwrapped}: init at 2026.7
Date: Thu, 08 Oct 2026 13:38:43 +0000
Message-ID: <558921.c6061127507@nixpkgs.nixlore.dev>
In-Reply-To: <558921@nixpkgs.nixlore.dev>
References: <558921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558921#issuecomment-6061127507
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the native `mpm` from the comment above for packaging MATLAB itself, in case it helps with the `fetchMpm` plans.

First attempt was a store install from per-product downloads ([fetcher](https://github.com/arunoruto/flake/blob/c8a9dffad7e5b32c2b1bde488bfc44eb8e8b75e6/packages/top-level/matlab/fetcher.nix), [package](https://github.com/arunoruto/flake/blob/c8a9dffad7e5b32c2b1bde488bfc44eb8e8b75e6/packages/top-level/matlab/package.nix)):

- `mpm download --no-deps --products=<one product>` fetches a single product, and pinning the update (`--release=R2025aU1`) makes the downloads byte-identical, so a FOD works. The `mpm/` folder in the download is a copy of the launcher and should be dropped, otherwise every mpm bump changes every hash.
- Downloads can be merged into one `--source` for `mpm install`, but only MATLAB's `ProductFilesInfo.xml` may be kept: it has a checksum, and editing its product list makes mpm reject the folder.
- `mpm install` runs `bin/glnxa64/registerWithOS` from the fresh install, so the install step itself needs an FHS env (works fine inside the build sandbox).

It worked, but needs a hash per product and update, which nobody can keep track of (and Hydra can't verify unfree builds anyway). So I switched to a Steam-like setup instead ([package](https://github.com/arunoruto/flake/blob/5cfbb50f3df267063ba5f050f6f1deb8de51eff5/packages/top-level/matlab/package.nix), [module](https://github.com/arunoruto/flake/blob/5cfbb50f3df267063ba5f050f6f1deb8de51eff5/modules/nixos/programs/matlab/module.nix)): an FHS env, MATLAB installed per user into `$XDG_DATA_HOME/matlab/<release>`, and a small `matlab-sync` that compares `mpm list` with a declared product list and installs only what's missing.

Two runtime gotchas that apply to any MATLAB-in-FHS approach:

- The session's `LD_LIBRARY_PATH` (pipewire-jack, sane, alsa on NixOS) makes MATLAB exit silently or crash with double frees. Unsetting it in the FHS profile fixes it and loses nothing: buildFHSEnv's `ld.so.conf` always lists `/run/opengl-driver/lib`, so the GPU driver is still found wherever `hardware.graphics` provides it.
- The MathWorks Service Host that MATLAB installs into `~/.MathWorks` at runtime ships libraries requiring an executable stack, which glibc >= 2.41 refuses: `GLIBC_TUNABLES=glibc.rtld.execstack=2`.

With that, R2025a runs natively on NixOS (desktop included), with your `mpm` underneath.
