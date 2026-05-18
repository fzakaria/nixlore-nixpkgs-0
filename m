From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vite-plus: init at 0.1.18
Date: Mon, 18 May 2026 23:24:57 +0000
Message-ID: <500492.rc3262753987@nixpkgs.nixlore.dev>
In-Reply-To: <500492.patch.1af3f381ec54@nixpkgs.nixlore.dev>
References: <500492@nixpkgs.nixlore.dev> <500492.patch.1af3f381ec54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500492#discussion_r3262753987
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vite-plus/package.nix b/pkgs/by-name/vi/vite-plus/package.nix

darwin fix
```suggestion
      # fspy's preload libraries (fspy_preload_unix, fspy_preload_windows)
      # use the nightly `c_variadic` feature and cannot be compiled with
      # stable rustc. They are artifact deps that fspy embeds as bytes via
      # include_bytes!(env!("CARGO_CDYLIB_FILE_...")). Remove them from
      # fspy's dep list — we provide a stub cdylib instead (see preBuild).
      # Also remove fspy_test_bin (dev-dep with artifact = "bin").
      for f in $out/git/*/crates/fspy/Cargo.toml; do
        if [ -f "$f" ]; then
          sed -i \
            -e '/fspy_preload_unix/d' \
            -e '/fspy_preload_windows/d' \
            -e '/fspy_test_bin/d' \
            "$f"
        fi
      done
      
      # fspy's macOS build script downloads helper binaries at build time.
      # Avoid network access; fspy is already stubbed below for nixpkgs.
      for f in $out/git/*/crates/fspy/build.rs; do
        if [ -f "$f" ]; then
          sed -i '/fn fetch_macos_binaries(out_dir: &Path) -> anyhow::Result<()> {/a\
            if env::var("CARGO_CFG_TARGET_OS").unwrap() == "macos" {\
              let stub = out_dir.join("nixpkgs-fspy-macos-stub");\
              fs::write(&stub, b"#!/bin/sh\\nexit 127\\n")?;\
              materialized_artifact_build::register("oils_for_unix", &stub);\
              materialized_artifact_build::register("coreutils", &stub);\
              return Ok(());\
            }' "$f"
        fi
      done
    '';
```
