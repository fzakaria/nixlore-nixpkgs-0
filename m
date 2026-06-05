From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] changedetection-io: Update Playwright driver URL and image source
Date: Fri, 05 Jun 2026 09:43:33 +0000
Message-ID: <528320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528320
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### 1st change - Docker Image:
The old image states its deprecated and to be replaced in favor of the "chromium" image.
` NOTE: This is the old v1 of Browserless. We would recommend using version 2 instead.`
source: https://hub.docker.com/r/browserless/chrome

### 2nd change - playwright URL:
To me it looks like "--disable-web-security" is not a valid option anymore.
Well at least I get better results removing that option.

## Things done
- [x] overwrote those options in my setup
-> set the playwright endpoint without the disable-web-security flag as proxy in changedetection-io website settings. But still need this applied because the preview browser in the watchers settings still runs with that flag.
-> set the docker image via mkForce to the oci-container, update works fine.

Template

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

### Package Maintainers
@MikaelFangel @thanegill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528320
base-commit: e91830af5eb4b2394ddd405998dec32f0ef18a51
