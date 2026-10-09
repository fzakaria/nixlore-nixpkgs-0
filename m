From: "jgopel" <jgopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grafanaPlugins: fix update script writing wrong zipHash
Date: Fri, 09 Oct 2026 15:19:46 +0000
Message-ID: <572162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572162
X-GitHub-Login: jgopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 4fdedf5f0810 the update script decides between a single 'any'
hash and per-platform hashes based on which archives Grafana publishes.
However, the script can only replace the version and hash strings in a
package; it cannot change whether the package's zipHash is a single
string or a per-platform set. When Grafana publishes per-platform
archives for a package with a single zipHash, each per-platform update
overwrites the same string, and the last one (darwin-arm64) wins. The
package keeps fetching the all-platform archive, so it fails to build
with a hash mismatch on every platform.

For example, yesoreyeram-infinity-datasource 4.1.0 was pinned to the
darwin-arm64 hash this way. prometheus, loki, jaeger, tempo, and
grafana-sentry-datasource are in the same situation and would break the
next time the script updates them.

Instead, choose the hash based on the package's own zipHash shape,
which the script can determine from whether its src URL requests a
specific platform. A single zipHash always gets the 'any' hash, which
remains valid for every platform even when Grafana also publishes
per-platform archives. If Grafana stops publishing the archive a
package needs, the update fails instead of writing a wrong hash, and
switching the package's zipHash shape is left as a packaging decision.

Also fix the yesoreyeram-infinity-datasource 4.1.0 zipHash.

Assisted-by: Amp (Claude Opus 5.5 high, GPT-6 Astra xhigh, GPT-5.6 Sol, GLM-5.3)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572162
base-commit: cbdb9bb6b3aa27399ffa16eb6942b2f062d88fc7
