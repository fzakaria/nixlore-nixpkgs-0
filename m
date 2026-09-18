From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] angie: 1.12.1 -> 1.12.2
Date: Fri, 18 Sep 2026 17:54:30 +0000
Message-ID: <564668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564668
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.12.2 is a security-only release: the only upstream change is the fix for CVE-2026-90439, ported from nginx 1.31.6. Nothing else in the expression is touched, version and source hash only, no configuration changes, no new or removed directives, and no NixOS module impact.

* Address [CVE-2026-90439](https://nvd.nist.gov/vuln/detail/CVE-2026-90439); [Angie 1.12.2 release notes](https://github.com/webserver-llc/angie/releases/tag/Angie-1.12.2)

**Affected configuration** (upstream advisory): with an OpenSSL lacking native HTTP/3 support (3.5.0 or earlier), if the default server for the address that accepted a regular HTTPS request also used HTTP/3 (`listen ... quic`, possibly on a different port), while SNI selected a server block without HTTP/3, limited worker process memory corruption or a worker process crash could occur.

**Impact for Nixpkgs:** the default build links `openssl_3_6` (3.6.4 on current master), which has native HTTP/3 support, so the affected configuration is not reachable in the default build. The update keeps us current, and matters for consumers overriding `openssl` to 3.5.0 or earlier (`openssl` is threaded through `pkgs/servers/http/nginx/generic.nix`).

### Test evidence

Built from this branch on `x86_64-linux`:

- `nix-build -A angie.passthru.tests` - all three pass:
  - `nixosTests.nginx-variants.angie`
  - `nixosTests.angie-api` - asserts the `/status/` API reports `.angie.version == 1.12.2`, access control (200/403), location-zone counters (200=1, 403=3, 404=3, total=7) and upstream peer states
  - `nixosTests.nginx-http3.angie` - asserts `HTTP/3 200`, `HTTP/3 404`, a file download and the access-log User-Agent, i.e. it exercises the code path this CVE fixes
- `./result/bin/angie -v` reports `Angie/1.12.2`, and `angie -V` lists `--with-http_v3_module`
- live smoke test on a temporary prefix: `HTTP/1.1 200`, `Server: Angie/1.12.2`, and `/status/` reporting `"version": "1.12.2"`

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

### Automation/AI disclosure

The change was prepared with assistance from Hermes Agent (deepseek-v4.1-flash): it located the release, computed the source hash, and drafted the two-line diff. I hand-applied and reviewed the change, built the package, and ran the tests listed above. The commit carries the corresponding `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/564668
base-commit: f902cd4c26983bf035c9e727f6287237e5197e67
