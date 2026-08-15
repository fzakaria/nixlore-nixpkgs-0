From: "petertriho" <petertriho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tokscale: 4.0.4 -> 4.13.0
Date: Sat, 15 Aug 2026 11:20:41 +0000
Message-ID: <552951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552951
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates `tokscale` from 4.0.4 to 4.13.0 (9 releases behind), and fixes the reason the nixpkgs-update bot (r-ryantm) could not auto-update this package since 2026-07-05.

### Why the bot stopped updating this package

The bot logs ([tokscale logs](https://nixpkgs-update-logs.nix-community.org/tokscale/)) show it detected every release since 4.0.10 and produced the correct diff, but then discarded it because `nix-build` failed. Example from the [2026-08-11 run](https://nixpkgs-update-logs.nix-community.org/tokscale/2026-08-11.log):
````
stderr=```
[tokscale] Warning: models.dev pricing fetch failed (models.dev network error: error sending request for url (https://models.dev/api.json)); continuing with the remaining pricing sources
Error: pricing data is unavailable for submission
```

failures:
    test_auto_pinning_never_overwrites_a_settings_file_it_could_not_read
    test_auto_pinning_recovers_from_a_bucket_timezone_that_names_no_zone
    test_first_run_pins_the_host_timezone_without_changing_its_own_output
    test_submit_dry_run_preserves_local_date_ahead_of_utc
    test_submit_excluding_only_generic_gemini_usage_does_not_promise_submission
    test_unpinned_first_scan_still_buckets_by_the_host_timezone
````

Upstream added 6 tests in `cli_tests` that fetch pricing data from `models.dev`, which the build sandbox blocks. This PR adds the same `--skip` treatment to those 6 tests that the file already applies to 4 older network tests, so `nix-build` passes again and the bot can resume auto-updates.

## Things done

- Built on platform(s):
  - [x] x86_64-linux (`nix-build -A tokscale .`: `cargo test` 144 passed, 10 filtered out, 0 failed; `versionCheckHook` reports `tokscale 4.13.0`)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested basic functionality of all binary files (only `tokscale --version` checked; the CLI reports token usage and is interactive)
- [x] Tested compilation of all packages that depend on this change: no other package references `tokscale`; it is a leaf package
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the changed function
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Determined the impact on package disk size (by running `nix path-info -dS` before and after)
- [x] Ensured that relevant documentation is up to date (no docs in nixpkgs for this package)
- [x] Added a release notes entry if the change is major or breaking (routine update; none needed)
- [ ] Added a maintainer (maintainer `@kpbaks` unchanged)

Diff: https://github.com/junhoyeo/tokscale/compare/v4.0.4...v4.13.0
Changelog: https://github.com/junhoyeo/tokscale/releases/tag/v4.13.0

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552951
base-commit: c28bf7658b27a98245048dbdd4c341b75db9ace5
