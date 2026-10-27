From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/calibre-web: add options.enableKoboSync
Date: Tue, 27 Oct 2026 09:00:31 +0000
Message-ID: <579591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579591
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable Kobo sync declaratively:
```nix
{
  services.calibre-web = {
    enable = true;
    options.enableKoboSync = true;
  };
}
```
The option adds the package's `optional-dependencies.kobo` (`jsonschema`) to Calibre-Web's Python environment, and writes `config_kobo_sync = 1` to its settings table on start. Without `jsonschema`, Calibre-Web never registers its Kobo endpoints, and the admin page hides the Kobo setting, so until now Kobo sync needed an overlay.

Like `enableKepubify`, `false` writes nothing, so a setting saved in the web UI stays.

`nixosTests.calibre-web` gains a `kobo` node with the option on. A Kobo token gets the library's EPUB from `/kobo/<token>/v1/library/sync`, while the existing node answers the same path with 404. The test also clears the start limit before its restart: both nodes fail until their library exists, and the second node to boot hit that limit.

#503133 (draft, stale) adds package-level `with*` flags for every optional dependency group. This PR only touches the module and works with today's package. If #503133 lands, `enableKoboSync` can use its `withKobo` instead of `overridePythonAttrs`.

I wrote the change and the tests with Claude Code (Claude Opus 5.5), and the commit's `Assisted-by:` trailer discloses it. I reviewed it myself, per the automation/AI policy.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.calibre-web`, with the new `kobo` node.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579591
base-commit: 55227b7b48c48274cd6c167f2196b2d9a8da632f
