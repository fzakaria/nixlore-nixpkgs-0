From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] angie: 1.12.3 -> 1.12.4
Date: Fri, 16 Oct 2026 19:05:04 +0000
Message-ID: <574938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574938
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Bump angie from 1.12.3 to 1.12.4. Two lines change in `pkgs/servers/http/angie/default.nix`, the `version` and the source `hash`. Nothing else moves, and both local patches still apply to the new tree, `nix-etag-1.15.4.patch` at the same offsets as on 1.12.3 and `nix-skip-check-logs-path.patch` unchanged.

This is a security-only release. Angie 1.12.4 ports five fixes from nginx 1.31.7 ([release notes](https://en.angie.software/news/releases/angie-1-12-4/), [tag](https://github.com/webserver-llc/angie/releases/tag/Angie-1.12.4)):

- [CVE-2026-93479](https://nvd.nist.gov/vuln/detail/CVE-2026-93479), variables in the `root` or `log_format` directives could cause worker process memory corruption or a worker process crash.
- [CVE-2026-97629](https://nvd.nist.gov/vuln/detail/CVE-2026-97629), `ssl_session_cache` with the `shared` parameter and no `ssl_session_ticket_key` directive let an attacker forge a TLS session and bypass client certificate verification.
- [CVE-2026-95101](https://nvd.nist.gov/vuln/detail/CVE-2026-95101), proxying over HTTP/3 could treat part of an unknown frame as the request body, bypassing `client_max_body_size` or injecting data into the proxied request.
- [CVE-2026-15176](https://nvd.nist.gov/vuln/detail/CVE-2026-15176), the `alias` directive combined with a URI-changing `rewrite` and a later evaluation of `$request_filename` could cause memory corruption or a worker process crash.
- [CVE-2026-97205](https://nvd.nist.gov/vuln/detail/CVE-2026-97205), SSI with `include virtual` commands under asynchronous file I/O could cause memory corruption or a worker process crash.

**Impact for Nixpkgs.** Unlike the 1.12.2 bump, these are not gated behind one OpenSSL build. The default angie build compiles `--with-http_ssl_module`, `--with-http_v3_module`, `--with-file-aio` and `--with-threads`, so four of the five are reachable in a default build whenever the triggering configuration is used. The exception is CVE-2026-97205, which needs the SSI module, and nixpkgs does not compile `--with-http_ssi_module` into the default angie build.

This is a security release, so a backport to release-26.05 is warranted.

###### Test results

Built and tested from this branch on `x86_64-linux`:

- `nix build .#angie` builds 1.12.4 with both local patches applied.
- `nix-build -A angie.passthru.tests` builds all three tests, 64 `must succeed` steps across them and 0 failures, with the three VM runs finishing in 7.39 s, 9.87 s and 10.31 s. The `angie-api` test includes the assertion that `.angie.version` reports `1.12.4`, and `angie-http3` covers HTTP/3 200 and 404.
- No `Test failed`, no `FAIL` and no `Traceback` in the transcript.

**AI assistance.** The change and the build and test runs are the submitter's. This text was drafted with Hermes Agent (deepseek-v4.1-flash) from those verified results and reviewed by the submitter before posting.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574938
base-commit: fb8c0979366e52bd4391d8781e2e666b017a6e47
