From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/docker-registry: fix mkIf misuse and OCI manifest test
Date: Sun, 08 Mar 2026 07:13:41 +0000
Message-ID: <497827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497827
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two bugs in the docker-registry module. Both cause the NixOS test to fail.

`registryConfig.redis` was wrapped in `lib.mkIf` inside a let binding. `mkIf` only works inside module config definitions. In a plain let binding it serializes its internal structure instead of conditionally omitting the value. That got written straight into the JSON config file. docker-registry silently ignored the unknown keys, so this went unnoticed since #37871 in 2018. It also meant `enableRedisCache = true` never actually configured redis.

Fixed by switching to `lib.optionalAttrs`, same pattern already used on the line above for `storagePath`.

The test's `curl` sends `Accept: application/vnd.docker.distribution.manifest.v2+json`, but distribution v3 (#395747) defaults to OCI manifests. The `HEAD` request 404s, `Docker-Content-Digest` comes back empty, and the `DELETE` fails.

Fixed by changing the accept header to `application/vnd.oci.image.manifest.v1+json`.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/497827
base-commit: 8deac14691105b40100bf95edf0323af58b414ce
