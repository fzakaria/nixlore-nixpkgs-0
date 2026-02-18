From: "ynty" <ynty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zed-editor 0.223.3 on aarch64-darwin
Date: Wed, 18 Feb 2026 10:23:37 +0000
Message-ID: <491720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491720
X-GitHub-Login: ynty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

On ARM macOS, add Zed to `flake.nix`:

```nix
{
  description = "My nix-darwin Configuration for Apple Silicon macOS via Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    nix-homebrew.url = "github:zhaofengli/nix-homebrew";
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
      nix-homebrew,
    }:
    let
      configuration =
        { pkgs, ... }:
        {
          # List packages installed in system profile. To search by name, run:
          # $ nix-env -qaP | grep wget
          environment.systemPackages = with pkgs; [
            zed-editor
            # ......
          ];

          # ......

          # Necessary for using flakes on this system.
          nix.settings.experimental-features = "nix-command flakes";

          # Set Git commit hash for darwin-version.
          system.configurationRevision = self.rev or self.dirtyRev or null;

          # Used for backwards compatibility, please read the changelog before changing.
          # $ darwin-rebuild changelog
          system.stateVersion = 6;

          # The platform the configuration will be used on.
          nixpkgs.hostPlatform = "aarch64-darwin";
        };
    in
    {
      darwinConfigurations."my-mac" = nix-darwin.lib.darwinSystem {
        modules = [
          configuration
          nix-homebrew.darwinModules.nix-homebrew
          {
            # ......
            };
          }
        ];
      };

      # Expose the package set, including overlays, for convenience
      darwinPackages = self.darwinConfigurations."my-mac".pkgs;
    };
}
```

Then, switch to this flake:

```sh
sudo darwin-rebuild switch --flake .#my-mac --option substituters "https://mirror.sjtu.edu.cn/nix-channels/store" --show-trace
```

> P.S. Some of the relevant log output have been omitted since it is longer than 65536 characters, and the full log output can be found here: 
> https://clipb.in/bohPLmk
> https://clipb.in/p95KBe8

> P.S. I discovered this issue while testing in a macOS virtual machine on Parallels Desktop. However, it shouldn't affect the build results, since Metal API should be supported in macOS virtual machines according to the doc from Parallels.
> https://kb.parallels.com/en/124138

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/321892200

### Relevant log output

```console
error: gpui@0.2.2: metal shader compilation failed:
error: failed to run custom build command for `gpui v0.2.2 (/nix/var/nix/builds/nix-40809-3735041987/source/crates/gpui)`

Caused by:
  process didn't exit successfully: `/nix/var/nix/builds/nix-40809-3735041987/source/target/release/build/gpui-2c03cef307aac420/build-script-build` (exit status: 1)
  --- stdout
  cargo::rustc-check-cfg=cfg(gles)
  cargo:rustc-link-lib=framework=System
  cargo:rerun-if-env-changed=TARGET
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64-apple-darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64_apple_darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
  cargo:rerun-if-changed=src/platform/mac/dispatch.h
  cargo:rerun-if-changed=/nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/resource-root/include/*.h
  cargo:rerun-if-changed=/nix/store/wnkxqz5hg513lqfxjin93kxhfjmf4324-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/**/*.h
  cargo:rerun-if-changed=/nix/var/nix/builds/nix-40809-3735041987/source/crates/gpui/src/scene.rs
  cargo:rerun-if-changed=/nix/var/nix/builds/nix-40809-3735041987/source/crates/gpui/src/geometry.rs
  cargo:rerun-if-changed=/nix/var/nix/builds/nix-40809-3735041987/source/crates/gpui/src/color.rs
  cargo:rerun-if-changed=/nix/var/nix/builds/nix-40809-3735041987/source/crates/gpui/src/window.rs
  cargo:rerun-if-changed=/nix/var/nix/builds/nix-40809-3735041987/source/crates/gpui/src/platform.rs
  cargo:rerun-if-changed=/nix/var/nix/builds/nix-40809-3735041987/source/crates/gpui/src/platform/mac/metal_renderer.rs
  cargo:rerun-if-changed=./src/platform/mac/shaders.metal
  cargo::error=metal shader compilation failed:
  error: tool 'metal' not found


  --- stderr
  Failed to run rustfmt: No such file or directory (os error 2) (non-fatal, continuing)
warning: build failed, waiting for other jobs to finish...
error: command `/nix/store/v4bvnkm0p5x41fhybskr0cf2zvkgyrvv-cargo-1.92.0/bin/cargo test --no-run --message-format json-render-diagnostics --features visual-tests --profile release --target aarch64-apple-darwin --offline` exited with code 101
```

### Additional context

`flake.lock` file (updated today):

```json
{
  "nodes": {
    "brew-src": {
      "flake": false,
      "locked": {
        "lastModified": 1769363988,
        "narHash": "sha256-BiGPeulrDVetXP+tjxhMcGLUROZAtZIhU5m4MqawCfM=",
        "owner": "Homebrew",
        "repo": "brew",
        "rev": "d01011cac6d72032c75fd2cd9489909e95d9faf2",
        "type": "github"
      },
      "original": {
        "owner": "Homebrew",
        "ref": "5.0.12",
        "repo": "brew",
        "type": "github"
      }
    },
    "nix-darwin": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1771371916,
        "narHash": "sha256-G14VTfmzzRYxAhtEBNanQgCNA++Cv0/9iV4h/lkqX9U=",
        "owner": "nix-darwin",
        "repo": "nix-darwin",
        "rev": "aff4c008cec17d6a6760949df641ca0ea9179cac",
        "type": "github"
      },
      "original": {
        "owner": "nix-darwin",
        "ref": "master",
        "repo": "nix-darwin",
        "type": "github"
      }
    },
    "nix-homebrew": {
      "inputs": {
        "brew-src": "brew-src"
      },
      "locked": {
        "lastModified": 1769437432,
        "narHash": "sha256-8d7KnCpT2LweRvSzZYEGd9IM3eFX+A78opcnDM0+ndk=",
        "owner": "zhaofengli",
        "repo": "nix-homebrew",
        "rev": "a5409abd0d5013d79775d3419bcac10eacb9d8c5",
        "type": "github"
      },
      "original": {
        "owner": "zhaofengli",
        "repo": "nix-homebrew",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1771177547,
        "narHash": "sha256-trTtk3WTOHz7hSw89xIIvahkgoFJYQ0G43IlqprFoMA=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "ac055f38c798b0d87695240c7b761b82fc7e5bc2",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nix-darwin": "nix-darwin",
        "nix-homebrew": "nix-homebrew",
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/29nxw96bzvbq1iygh54jh2cxjggx2php-source`

### Notify maintainers

@GaetanLepage @niklaskorz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491720
