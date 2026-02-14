From: "thomas-zahner" <thomas-zahner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lychee: 0.22.0 -> 0.23.0
Date: Sat, 14 Feb 2026 19:36:37 +0000
Message-ID: <490484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490484
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As we fully switched from OpenSSL to Rustls we now need `cacert` and set `SSL_CERT_FILE`. In turn we can remove `pkg-config` and `openssl`.

Not setting `SSL_CERT_FILE` will make the tests fail:
```
       > thread 'commands::check::tests::test_invalid_url' (10895) panicked at lychee-bin/src/commands/check.rs:343:64:
       > called `Result::unwrap()` on an `Err` value: BuildRequestClient(reqwest::Error { kind: Builder, source: General("No CA certificates were loaded from the system") })
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/490484
base-commit: c81709bd1185b13c1b16d6ae926cde1a3f363131
