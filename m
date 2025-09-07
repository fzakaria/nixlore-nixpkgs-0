From: "vrinek" <vrinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zed-editor
Date: Sun, 07 Sep 2025 13:00:55 +0000
Message-ID: <440850.c3263760005@nixpkgs.nixlore.dev>
In-Reply-To: <440850@nixpkgs.nixlore.dev>
References: <440850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440850#issuecomment-3263760005
X-GitHub-Login: vrinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same build failure on commit c5667f479aff9d91393588e6bdea5db842bf3ced:

```
• Added input 'nixpkgs-master':
    'github:NixOS/nixpkgs/c5667f479aff9d91393588e6bdea5db842bf3ced?narHash=sha256-Pcocvnpb6ZlpF%2BR0LqMl/MttthjOrmuKerGcIae2F/s%3D' (2025-09-07)
error: builder for '/nix/store/090xyfkjsykjrn8ihw49r3jgg5c8r157-zed-editor-0.202.7.drv' failed with exit code 101;
       last 21 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/vfws5q0bnjx6k1dmdj97zva43y2gkjsr-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > applying patch /nix/store/j9pcihsbcjnl92g84ag7bll3xk7ypr83-0002-fix-duplicate-reqwest.patch
       > patching file Cargo.lock
       > Hunk #1 succeeded at 13636 (offset 1474 lines).
       > applying patch /nix/store/l8amxzx9dznpgaspwqiq7xmsqm4scxrj-0001-linux-linker.patch
       > patching file .cargo/config.toml
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/zed-editor-0.202.7-vendor/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > Installing cargo-about@^0.7...
       > error: could not find `cargo-about` in registry `crates-io` with version `^0.7`
       For full logs, run:
         nix log /nix/store/090xyfkjsykjrn8ihw49r3jgg5c8r157-zed-editor-0.202.7.drv
```
