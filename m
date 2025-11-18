From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] venator: init at 1.0.4
Date: Tue, 18 Nov 2025 23:29:32 +0000
Message-ID: <428403.c3549870691@nixpkgs.nixlore.dev>
In-Reply-To: <428403@nixpkgs.nixlore.dev>
References: <428403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428403#issuecomment-3549870691
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, committer here. I was going to merge it, so I rebased it and found out it wasn't building on aarch64-darwin. This is because of this error:

```
       > patching script interpreter paths in node_modules
       > ~/source
       > Finished npmConfigHook
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /nix/var/nix/b/5d8gyg8awf7h7fap4s9ywsjq6c/source/Cargo.lock and /nix/var/nix/b/5d8gyg8awf7h7fap4s9ywsjq6c/venat
or-1.0.4-vendor/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing tauriBuildHook
       > ~/source/venator-app/src-tauri ~/source
       > cargo-tauri.hook cargoFlags: -j 16 --target aarch64-apple-darwin --offline --profile release
       > cargo-tauri.hook tauriFlags: --bundles app --target aarch64-apple-darwin
       >         Info Looking up installed tauri packages to check mismatched versions...
       >        Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
       > tauri (v2.2.3) : @tauri-apps/api (v2.0.1)
       > tauri-plugin-dialog (v2.2.0) : @tauri-apps/plugin-dialog (v2.0.0)
       > tauri-plugin-fs (v2.2.0) : @tauri-apps/plugin-fs (v2.0.0)
       > tauri-plugin-clipboard-manager (v2.2.0) : @tauri-apps/plugin-clipboard-manager (v2.0.0)
       For full logs, run:
          nix log /nix/store/wi0g40i6j9vxdag5x8jm4qap0ypc7nf6-venator-1.0.4.drv
```

Comparing with #461098 I noticed the only relevant difference was just that `npmRoot` was set in this one in the main derivation. which. um. what. This seems super janky and I don't understand why it made a difference.

I'm working on this, will push to your PR and merge.
