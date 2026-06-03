From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] OpenRCT2: Allow Overriding Asset Sources
Date: Wed, 03 Jun 2026 01:16:13 +0000
Message-ID: <527361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527361
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that https://github.com/NixOS/nixpkgs/pull/225894 appears to be abandoned, so I decided to make my own PR to attempt to address the underlying issue myself.

The review comments on the old PR suggested using `srcs` to handle the multiple source inputs. I experimented with that solution, but found it was some problems with using that:

* Using a list for the sources makes it more difficult to handle the multiple sources due to the different logic required for each. Essentially, the list must be kept in a consistent order, which makes it more prone to error, especially when overriding it.
* The different handling required causes the default unpacking phase to not work correctly. In particular, it just unpacks everything into the same directory, which causes complications with ensuring the data directory has the correct structure from all the different source zip files. (It's in theory possible to make it work by specifying which inner-directories go where, but that is more prone to error, and assumes that there's no overlap in directory names between the different zip files.)
* Lastly, the update script utilizes update-source-version, which requires the updated source (in this case, the actual source code) to be directly referencable (eg. as `<package>.src`). This is incompatible with `srcs`, since referencing a specific element requires a call to `elemAt`, which doesn't work for this.

Next, I considered using a `passthru.srcs` attrset for all the sources. This is most commonly used in nixpkgs for cases where the source is different for different platforms / architectures, but it seemed like a good option to resolve the above issues. While it worked, I found it wasn't ideal, because it made it less idiomatic, potentially broke backport-ability (since it changed how overriding the version worked), and required completely replacing the unpacking phase, making it less versatile (eg. you couldn't override the source code to load from an archive).

In the end, I decided on using an attrset in `passthru`, but only for the asset zip files. This makes it simple to override the asset versions used in the build without over-complicating the package script. This also allowed for modifying the version checks to use `mapAttrsToList` rather than explicitly checking each assets individually.

While I was in this file, I decided to make a few small, mostly unrelated changes as well:

* Added a `verifyAssets` argument (default `true`) to control whether to verify that the asset sources are correct. This allows overrides to disable the check, in case they are specifically trying to modify the default assets for the build.
* Removed the now unnecessary patch for loading the changelog. This issue was resolved upstream with https://github.com/OpenRCT2/OpenRCT2/pull/24878 (with it now first searching relative to the executable), and I confirmed that this now works without the patch applied.
* Added `zstd` as an explicit build input. This is now required as of https://github.com/OpenRCT2/OpenRCT2/pull/24734, and should be explicitly added to the build. This was working previously, I assume, because another build input itself used zstd (probably freetype?), but this could potentially change in the future, so adding this in now makes this build more stable.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527361
base-commit: bdbb37bff4466dad773d8bac2b80615de527b19e
