From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-required-mounts: Gracefully exit when derivation is absent
Date: Wed, 02 Sep 2026 09:02:57 +0000
Message-ID: <559053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559053
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


When derivation is absent, current code would prevent the build and produce an unexpected error like this:
```
ERROR:root:/nix/store/qs3g6m1yyms1l9qhqwkvwh5jb7a6n9as-pre-eval.drv doesn't exist. Cf. https://github.com/NixOS/nix/issues/9272 Exiting the hook
ERROR:root:Couldn't parse the output of`nix show-derivation`. Expected JSON, observed:
ERROR:root:
Traceback (most recent call last):
File "/nix/store/kw6y875jj193lzzzisqj1vjib8jrhfa0-nix-required-mounts-0.0.1/bin/.nix-required-mounts-wrapped", line 9, in <module>
  sys.exit(entrypoint())
           ~~~~~~~~~~^^
File "/nix/store/kw6y875jj193lzzzisqj1vjib8jrhfa0-nix-required-mounts-0.0.1/lib/python3.13/site-packages/nix_required_mounts.py", line 294, in entrypoint
  parsed_drv: dict = parse_derivation(args.derivation_path, args.nix_exe)
                     ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
File "/nix/store/kw6y875jj193lzzzisqj1vjib8jrhfa0-nix-required-mounts-0.0.1/lib/python3.13/site-packages/nix_required_mounts.py", line 91, in parse_derivation
  [canon_drv_path] = parsed_drv.keys()
                     ^^^^^^^^^^
UnboundLocalError: cannot access local variable 'parsed_drv' where it is not associated with a value
```
Fix this by actually exiting as the log suggests instead of letting Python eat its tail.
This lets us use builders with nix-required-mounts for regular remote builds without pushing derivations to them.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/559053
base-commit: 0292d3859fffeb2259dc24d91b4d1cc033565ffb
