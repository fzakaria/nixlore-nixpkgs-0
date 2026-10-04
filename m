From: "equwal" <equwal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Sun, 04 Oct 2026 07:36:22 +0000
Message-ID: <306159.c5977756921@nixpkgs.nixlore.dev>
In-Reply-To: <306159@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#issuecomment-5977756921
X-GitHub-Login: equwal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `pkgs/by-name/sw/swhkd/package.nix` at 9e58d98b5e8bc14e81a53e9f4f3244bf90900078, built with `callPackage` against current nixpkgs-unstable on x86_64-linux (non-NixOS: KISS Linux + Nix 2.24.9).

**Build**
- `cargoHash` is stale against current nixpkgs-unstable:
  ```
  specified: sha256-d/61hdyooYuqfOSTUcxVUJVhG98uexgPk7h6N1ptIgQ=
     got:    sha256-pqw28dnGCa1ptlPoQKOgjoCWnUvdcqrwz7NGEYLVXqk=
  ```
- With the new hash the build succeeds; checkPhase passes 50 tests, 0 failed.

**Outputs**
- `bin`: `swhkd --version` prints `Simple-Wayland-HotKey-Daemon 1.3.0-dev`; `swhks --help` works.
- `man`: swhkd.1, swhks.1, swhkd.5, swhkd-keys.5.
- `out`: only `share/polkit-1/actions/com.github.swhkd.pkexec.policy`.
- Running `swhkd -c` as a normal user exits with "Make sure to launch the binary with pkexec", as expected for this rev. I did not run it as root, and I did not run the NixOS module or VM test (no NixOS host).

**Still open, as far as I can tell at this head**
- `version` says `1.2.1-unstable-2024-04-06` but the binary reports 1.3.0-dev; upstream master has moved on as well, and since waycrate/swhkd#270 the daemon no longer needs pkexec (heyzec's comment). Bumping the rev would likely drop the polkit policy and the `out` output, which also settles the split-outputs / `moveToOutput` thread.
- `mv` instead of `moveToOutput` (SuperSandro2000).
- `libgcc` in `buildInputs` (SuperSandro2000, ivandimitrov8080).
- `meta` has no `mainProgram`, `platforms = lib.platforms.linux`, or `passthru.updateScript`, and `meta = with lib;` is discouraged now.
- Module: the `mkEnableOption`/`types.lines` suggestions are applied; `environment.systemPackages` still adds `cfg.package.out` (goes away if `out` is dropped), and the `extraConfig` description has an unclosed {manpage}`swhkd(5) role.

Disclosure: I used an AI tool (Claude Code, Claude Opus 5.5) to run the build/tests and draft this comment; I reviewed the results and the text.
