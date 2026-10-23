From: "bet4it" <bet4it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athas: 0.7.2 -> 0.17.0
Date: Fri, 23 Oct 2026 13:30:29 +0000
Message-ID: <577692.rc4360059301@nixpkgs.nixlore.dev>
In-Reply-To: <577692.rc4359313117@nixpkgs.nixlore.dev>
References: <577692@nixpkgs.nixlore.dev> <577692.rc4359313117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577692#discussion_r4360059301
X-GitHub-Login: bet4it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/athas/package.nix b/pkgs/by-name/at/athas/package.nix

Thanks for the thorough review! I've addressed all the comments in the latest push:

- **ARM / Platform-independent `node_modules`**: Updated `bun install` with `--backend=copyfile --cpu="*" --os="*"` and removed unused Windows `.exe` files in `installPhase`. This ensures the `node_modules` fixed-output derivation includes bindings for both x86_64 and aarch64 with a single shared hash, keeping `passthru.updateScript` compatible.
- **Self-updates & marker**: Kept `.bundle.createUpdaterArtifacts = false` in `postPatch`, and installed `$out/bin/managed-by-package-manager` in `postInstall`. Athas natively checks this marker in `app_update_mode()` and sets its mode to `External`.
- **Supported platforms**: Restored `platforms = [ "x86_64-linux" "aarch64-linux" ];` to avoid evaluation failures on architectures unsupported by Bun (such as i686).
- **`doCheck`**: Added a comment explaining that frontend and integration tests require a running display server / WebKitGTK environment.
- **`tauriBuildFlags`**: Removed `--ignore-version-mismatches` entirely — all `@tauri-apps/plugin-*` packages in `package.json` and `tauri-plugin-*` crates in `Cargo.lock` have matching versions in 0.17.0, so the flag is no longer necessary.
- **`__structuredAttrs`**: Re-enabled `__structuredAttrs = true;` to satisfy NPV-167.
