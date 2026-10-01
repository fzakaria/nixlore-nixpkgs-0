From: "nilo85" <nilo85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microclaw: init at 0.9.0
Date: Thu, 01 Oct 2026 09:05:39 +0000
Message-ID: <498144.c5928280370@nixpkgs.nixlore.dev>
In-Reply-To: <498144@nixpkgs.nixlore.dev>
References: <498144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498144#issuecomment-5928280370
X-GitHub-Login: nilo85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on NixOS 26.05 (x86_64-linux), consumed as `inputs.nixpkgs-microclaw.legacyPackages.x86_64-linux.microclaw` from a flake input on `microclaw-init` @ 09f00588b, replacing a locally rolled derivation of the release tarball. Works as-is — thanks for the package.

What I checked:

- **Build.** `nix build` pulls the whole closure fine: the single `cargoHash` covers the git-sourced GPUI/Zed crates, and the offline npm cache builds the web bundle that `build.rs` embeds. `cargoBuildFlags = [ "--package" "microclaw" ]` keeps the GPUI desktop app out of it, as intended. Tests run during the build and the `versionCheckHook` install check passes.
- **`buildFeatures` are real.** Easy to get wrong, so I inspected the binary: `sqlite-vec` is statically linked (`sqlite3_vec_init` + `SQLITE_VEC_AUTOEXT_INIT` present), and `journald` is genuinely compiled in — `tracing_journald::Layer` is monomorphized into `microclaw_engine`'s subscriber stack. The absence of `sd_journal_*` symbols and of `libsystemd` in `ldd` is expected, not a packaging gap: tracing-journald 0.3.2 depends only on `libc` and writes to `/run/systemd/journal/socket` directly. Runtime deps are just openssl + libgcc_s + glibc.
- **Config.** Ran `microclaw config check` against a config rendered by my own NixOS module (llm provider + model picker, `system_prompt_time_detail`, web host/port, sandbox block): `✓ Config OK`, no unknown keys.
- **In place.** `nixos-rebuild switch` over a live 0.6.1 deployment with an existing state db (sqlite/WAL, 42 installed skills, web + telegram channels). Managers initialize, Web UI answers, the existing sqlite db migrated in place.

Not covered here: darwin, and `sandbox.mode = "all"` (podman).

### On a `services.microclaw` module

I do have a hand-rolled `services.microclaw` module (~450 lines) and would genuinely like to upstream it eventually — it handles a declarative `microclaw.config.yaml`, a system user + `StateDirectory` under `/var/lib`, a seed-once writable runtime config (microclaw rewrites its own config from the Web UI, `/model`, `/provider`, which fails on a store path), and the Web UI password, which has no config key at all: microclaw stores only a hash in its state db, so it has to be applied with `microclaw web password` before start, ideally from a sops secret that never reaches the store.

That said I'd rather not push a service module from this PR, for two reasons: it needs a second maintainer who can carry NixOS module review/updates, and I don't have the capacity to be that person right now. Happy to hand it over or to contribute it later once someone is on board.
