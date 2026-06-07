From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ollama 0.30.5 (Darwin)
Date: Sun, 07 Jun 2026 22:15:03 +0000
Message-ID: <529280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529280
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

The attempt to build Ollama 0.30.5 with `darwin-rebuild` fails on my machine:

```
CMake Error at cmake/local.cmake:44 (message):
  MLX Metal requires Xcode's Metal toolchain.  Install Xcode, run `sudo
  xcode-select -s /Applications/Xcode.app/Contents/Developer`, then install
  the Metal toolchain with `xcodebuild -downloadComponent MetalToolchain`.
```

The thing is, I already did install both Xcode Version 26.5 (17F42) and its Metal toolchain, following the steps shown in my shell to the letter. There were no errors reported by Xcode, I accepted Apple's license, and adding the Metal Toolchain also went without a hitch:

Metal Toolchain 26.5 (17F42) [com.apple.MobileAsset.MetalToolchain: 17.0 (17F42)] (Installed)

I already tried adding
`/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin`
to `PATH`, but that made no difference. Rebooting did not resolve the issue either.


### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/c08145pfzdipdjaz3fldkfcbpr7dhy55-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
-- llama/compat: applied patch
-- llama/compat: applied patch
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
-- The C compiler identification is Clang 21.1.8
-- The CXX compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/l32bv33wqwkj2l1y8dp5x6h9r3q9im77-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
[31mCMake Error at cmake/local.cmake:44 (message):
  MLX Metal requires Xcode's Metal toolchain.  Install Xcode, run `sudo
  xcode-select -s /Applications/Xcode.app/Contents/Developer`, then install
  the Metal toolchain with `xcodebuild -downloadComponent MetalToolchain`.
Call Stack (most recent call first):
  cmake/local.cmake:83 (ollama_check_metal_toolchain)
  cmake/local.cmake:97 (ollama_default_mlx_backends)
  CMakeLists.txt:66 (include)

[0m
-- Configuring incomplete, errors occurred!
```

### Additional context

_No response_

### System metadata

- system: `"aarch64-darwin"`
- host os: `Darwin 25.5.0, macOS 26.5.1`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.34.7+1`
- nixpkgs: `/nix/store/slrb6y4glmnzavmh5bfzh0fnxbvbm6wk-source`

### Notify maintainers

@prusnak 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529280
