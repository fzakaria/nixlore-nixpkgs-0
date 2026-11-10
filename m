From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] elasticsearch: 7 -> 8
Date: Tue, 10 Nov 2026 14:24:01 +0000
Message-ID: <586141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586141
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elasticsearch 7 reached end of life in January 2026. #518825 moves the ELK stack straight to 9.x, but as noted there, existing 7.17 clusters [can't skip 8.x](https://www.elastic.co/docs/deploy-manage/upgrade/deployment-or-cluster/upgrade-717): Elastic requires 7.17 → 8.19 → 9.x. This PR adds the missing 8.19 step and makes it the default, so users can upgrade one major version at a time.

Breaking changes: [Elasticsearch 8.0 migration guide](https://www.elastic.co/guide/en/elasticsearch/reference/8.0/migrating-8.0.html)

Closes #245430.

## Changes

- **`elasticsearch8: init at 8.19.24`** (`pkgs/by-name/el/elasticsearch8`)
  - Binary tarball for x86_64-linux, aarch64-linux and aarch64-darwin. Elastic no longer publishes x86_64-darwin builds.
  - A small patch to `bin/elasticsearch-env` keeps a preset `ES_HOME` (the NixOS module relies on it) and defaults `ES_JAVA_HOME` to the Nix JDK. Only the `elasticsearch` launcher is wrapped, because the other CLI tools, such as `elasticsearch-plugin`, take their name from `$0`.
  - The JDK is pinned to 25. With JDK 21, which still uses the `COMPAT` locale provider, the entitlements checks added in 8.18 abort startup with a `NotEntitledException` for `IsoCalendarDataProvider`. This happens whenever no file-based log4j appender has loaded the calendar data first, as with the module's default logging config. Upstream bundles JDK 27.
  - Adds `passthru.tests` (version check and NixOS test) and an `updateScript`, which takes hashes for the package and its 8.x plugins from Elastic's `.sha512` files.
- **`elasticsearch: 7 -> 8`**
  - `elasticsearch` now points to `elasticsearch8`. `elasticsearch7` stays for the upgrade path.
  - Logstash and beats stay on 7.17, which Elastic supports against 8.x clusters. Bumping them is left to #518825.
  - `elasticsearchPlugins` follows the default. The 7.17 plugin set remains available as `elasticsearch7Plugins`, which was an alias until now.
  - On 8, `ingest-attachment`, `repository-s3` and `repository-gcs` throw, because they are part of Elasticsearch itself. `search-guard` throws because it has no release matching 8.19.24 (the latest is for 8.19.23).
  - NixOS module:
    - `gateway.auto_import_dangling_indices` is only set on 7, because 8 removed it.
    - On 8, `xpack.security.enabled: false` is set unless `extraConf` sets `xpack.security.enabled`. This keeps the previous behaviour. Without it, ES 8 auto-configures TLS and authentication on first start, rewriting the `elasticsearch.yml` the module copies on every start and breaking the `postStart` readiness probe.
  - New `nixosTests.elk.unfree.ELK-8`: elasticsearch8 with logstash, filebeat and metricbeat 7.17.
  - Release notes: a backward-incompatibility entry, and an update to the Zammad entry, which said Elasticsearch 8 wasn't available.

## Testing

The ELK tests are unfree and not run by CI. To run them:

```
NIXPKGS_ALLOW_UNFREE=1 NIXPKGS_ALLOW_INSECURE=1 nix-build -A nixosTests.elk.unfree.ELK-7 -A nixosTests.elk.unfree.ELK-8
```

Not tested: upgrading an existing 7.17 data directory in place, and the aarch64 builds.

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
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

AI disclosure: The changes and this description were written with Claude Code (claude-opus-5-5). I reviewed them, and the commits carry `Assisted-by:` trailers.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/586141
base-commit: e2aee6beb06d2cd51fa871e351d291863223b804
