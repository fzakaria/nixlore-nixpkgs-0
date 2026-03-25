From: "mahmoud-moursy" <mahmoud-moursy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cosmic-applets
Date: Wed, 25 Mar 2026 03:37:18 +0000
Message-ID: <503239.c4122914000@nixpkgs.nixlore.dev>
In-Reply-To: <503239@nixpkgs.nixlore.dev>
References: <503239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503239#issuecomment-4122914000
X-GitHub-Login: mahmoud-moursy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the logs, it seems like there's a difference between what happens in the `patchPhase` for the successful and unsuccessful builds.

## [Successful Hydra build's](https://hydra.nixos.org/build/325032139/nixlog/2) patchPhase

Looking at the **successful build**

```
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
applying patch /nix/store/mv5f1qhzr0mdff5vj7zx6qn1ccl1yqr0-dedup-cosmic-settings.patch
patching file Cargo.lock
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cosmic-applets-1.0.8-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
```

I must draw special attention to the line: **`applying patch /nix/store/mv5f1qhzr0mdff5vj7zx6qn1ccl1yqr0-dedup-cosmic-settings.patch`**

## [Unsuccessful Hydra build's](https://hydra.nixos.org/build/324399159/log) patchPhase

```
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cosmic-applets-1.0.8-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
```

Which lacks the above patch.
