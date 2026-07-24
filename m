From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stalwart_0_16: install webui to webui.zip instead of webui.tar.gz
Date: Fri, 24 Jul 2026 16:19:49 +0000
Message-ID: <545282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545282
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stalwart only knows about zip...
Was an original commit slop?

Resource error (resource.error) {
  causedBy = "crates/common/src/manager/application.rs:253",
  reason = "invalid Zip archive: Could not find EOCD",
  url = "file:///nix/store/h5c2hza661m829v1jin9qszyy74mqq02-webui-1.0.4/webui.tar.gz",
  details = "Failed to decompress application bundle"
}

test with something like:
```nix
(destroy "Application" {})
(create "Application" {
  "app-a" = {
    enabled = true;
    description = "Stalwart Web Application";
    resourceUrl = "file://${webui}/webui.zip";
    urlPrefix = {
      "/admin" = true;
      "/account" = true;
    };
  };
})
```
NOTE: I made this patch through github webui and haven't actually build it, but similar overlay works for me, so this should work too.

Also that one webadmin that is for stalwart 0.15 is shipped in zip format too, idk why this one was packaged in .tar.gz

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545282
base-commit: ccf57f6b6e4609dd1b59bbc70ed17dcce3b9d56c
