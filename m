From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osu-lazer: remove OSU_DISABLE_ERROR_REPORTING
Date: Thu, 28 May 2026 10:56:01 +0000
Message-ID: <525168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525168
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/ppy/osu/commit/48434dd683d095c42c01def8ff7cb95ce0a85ce4, the sentry configuration was changed to send errors to localhost rather than upstream's endpoin, but this caused a runtime error:
```console
Unhandled exception. System.ArgumentException: Invalid DSN: No public key provided.
   at Sentry.Dsn.Parse(String dsn)
   at Sentry.SentrySdk.InitHub(SentryOptions options)
   at Sentry.SentrySdk.Init(SentryOptions options)
   at Sentry.SentrySdk.Init(Action`1 configureOptions)
   at osu.Game.Utils.SentryLogger..ctor(OsuGame game, Storage storage) in /_/osu.Game/Utils/SentryLogger.cs:line 59
   at osu.Game.OsuGame.SetupLogging(Storage gameStorage, Storage cacheStorage) in /_/osu.Game/OsuGame.cs:line 354
   at osu.Framework.Platform.GameHost.Run(Game game)
   at osu.Desktop.Program.Main(String[] args) in /_/osu.Desktop/Program.cs:line 141
```
We fixed it by adding `OSU_DISABLE_ERROR_REPORTING=1` variable.

However after https://github.com/ppy/osu/commit/c74c54d7706ae823d2ca33203ba1eee15a1002b5 it works without the environment variable set.

To keep the build script a little bit cleaner and avoid small confusions like https://github.com/NixOS/nixpkgs/pull/521962#discussion_r3299077571, I think it's best to remove this environment variable.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/525168
base-commit: 22699b13158ae5429b233ce7b530113318b00755
