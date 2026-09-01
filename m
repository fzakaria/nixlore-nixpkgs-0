From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Tue, 01 Sep 2026 21:19:35 +0000
Message-ID: <553976.r5083135178@nixpkgs.nixlore.dev>
In-Reply-To: <553976@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976#pullrequestreview-5083135178
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good fix. Two thoughts, neither of which block merging from my perspective.

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · c27cdad491a991b11ed731760aa2ef8db0cb0410 → ae9d4825c05b2c073ab2219941230c45830b13f9

Expand this for a reproducible command.
```sh
npb --base c27cdad491a991b11ed731760aa2ef8db0cb0410 --head f165e44f135784a494bca3d4ab4834c139f0b37d --patch f165e44f135784a494bca3d4ab4834c139f0b37d...ae9d4825c05b2c073ab2219941230c45830b13f9 -s aarch64-linux -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

❌ → ❌ · 15 packages
- `curlMinimal.tests.ocaml-curly`
- `curlMinimal.tests.php-curl`
- `dart_frog_cli`
- `gitbutler`
- `jaspr_cli`
- `mono_repo`
- `pana.tests.json-output`
- `pana.tests.usage`
- `quarto.tests.quarto-check`
- `quartoMinimal.tests.quarto-check`
- `redisinsight`
- `rstudioServerWrapper`
- `rstudioWrapper`
- `tuliprox`
- `webdev`

🚫 → 🚫 · 29 packages (26 unique)
- `bazarr.tests.smoke-test`
- `cosmic-settings-daemon.tests.cosmic-autologin-noxwayland`
- `cosmic-settings-daemon.tests.cosmic-autologin`
- `cosmic-settings-daemon.tests.cosmic-noxwayland`
- `cosmic-settings-daemon.tests.cosmic`
- `dart_frog_cli.tests.create-project`
- `dart_frog_cli.tests.usage`
- `gitlab-ee`
- `gitlab.tests.nixos-test-passes.gitlab` = `gitlab-ee.tests.nixos-test-passes.gitlab`
- `gitlab.tests.nixos-test-passes.runner` = `gitlab-ee.tests.nixos-test-passes.runner`
- `homer.tests.caddy`
- `homer.tests.nginx`
- `jaspr_cli.tests.create-project`
- `jaspr_cli.tests.help-text`
- `mealie.tests.mealie`
- `misskey.tests.misskey`
- `rstudio.tests.rstudio-server` = `rstudio-server.tests.rstudio-server`
- `tuliprox.tests.tuliprox`
- `vaultwarden-webvault.tests.mysql`
- `vaultwarden-webvault.tests.postgresql`
- `vaultwarden-webvault.tests.sqlite-backup`
- `vaultwarden-webvault.tests.sqlite`
- `vikunja.tests.vikunja`
- `voicevox`
- `webdev.tests.usage`
- `zammad.tests.zammad`

✅ → ✅ · 57 packages (54 unique)
- `adw-gtk3`
- `ags`
- `bazarr`
- `bitfocus-companion`
- `bitwarden-desktop`
- `caelestia-cli`
- `caelestia-shell`
- `cosmic-settings-daemon`
- `curlMinimal.tests.coeurl`
- `curlMinimal.tests.curlpp`
- `curlMinimal.tests.fetchpatch`
- `curlMinimal.tests.haskell-curl`
- `curlMinimal.tests.pkg-config`
- `curlMinimal.tests.pycurl`
- `curlMinimal.tests.withCheck`
- `curlMinimal`
- `dart-sass.tests.simple`
- `dart-sass.tests.version`
- `dart-sass`
- `dart.tests.testCompile` = `dart-source.tests.testCompile`
- `dart.tests.testCreate` = `dart-source.tests.testCreate`
- `dart` = `dart-source`
- `dbmail`
- `domine`
- `ezquake`
- `fvm`
- `gitlab`
- `homer`
- `jekyll`
- `jsonnet`
- `mealie`
- `melos`
- `misskey`
- `n8n`
- `pana`
- `peertube`
- `protoc-gen-dart`
- `quarkdown`
- `quartoMinimal`
- `quarto`
- `r2modman`
- `rstudio-server`
- `rstudio`
- `rustdesk-flutter`
- `serverpod_cli`
- `shopware-cli`
- `snis-unwrapped`
- `snis`
- `unsure`
- `vaultwarden-webvault`
- `vikunja-desktop`
- `vikunja`
- `vscode-runner`
- `zammad`

### `x86_64-linux`

❌ → ❌ · 18 packages (16 unique)
- `cosmic-settings-daemon.tests.cosmic-autologin`
- `cosmic-settings-daemon.tests.cosmic-noxwayland`
- `cosmic-settings-daemon.tests.cosmic`
- `dart_frog_cli`
- `gitlab.tests.nixos-test-passes.gitlab` = `gitlab-ee.tests.nixos-test-passes.gitlab`
- `gitlab.tests.nixos-test-passes.runner` = `gitlab-ee.tests.nixos-test-passes.runner`
- `jaspr_cli`
- `misskey.tests.misskey`
- `mono_repo`
- `peertube.tests.peertube`
- `quarto.tests.quarto-check`
- `quartoMinimal.tests.quarto-check`
- `tuliprox`
- `vaultwarden-webvault.tests.mysql`
- `webdev`
- `zammad.tests.zammad`

🚫 → 🚫 · 8 packages
- `dart_frog_cli.tests.create-project`
- `dart_frog_cli.tests.usage`
- `gitlab-ee`
- `jaspr_cli.tests.create-project`
- `jaspr_cli.tests.help-text`
- `tuliprox.tests.tuliprox`
- `voicevox`
- `webdev.tests.usage`

✅ → ✅ · 78 packages (74 unique)
- `adw-gtk3`
- `ags`
- `bazarr.tests.smoke-test`
- `bazarr`
- `bitfocus-companion`
- `bitwarden-desktop`
- `caelestia-cli`
- `caelestia-shell`
- `cosmic-settings-daemon.tests.cosmic-autologin-noxwayland`
- `cosmic-settings-daemon`
- `curlMinimal.tests.coeurl`
- `curlMinimal.tests.curlpp`
- `curlMinimal.tests.fetchpatch`
- `curlMinimal.tests.haskell-curl`
- `curlMinimal.tests.ocaml-curly`
- `curlMinimal.tests.php-curl`
- `curlMinimal.tests.pkg-config`
- `curlMinimal.tests.pycurl`
- `curlMinimal.tests.withCheck`
- `curlMinimal`
- `dart-sass.tests.simple`
- `dart-sass.tests.version`
- `dart-sass`
- `dart.tests.testCompile` = `dart-source.tests.testCompile`
- `dart.tests.testCreate` = `dart-source.tests.testCreate`
- `dart` = `dart-source`
- `dbmail`
- `domine`
- `ezquake`
- `fvm`
- `gitbutler`
- `gitlab`
- `homer.tests.caddy`
- `homer.tests.nginx`
- `homer`
- `intune-portal.tests.intune`
- `intune-portal`
- `jekyll`
- `jsonnet`
- `mealie.tests.mealie`
- `mealie`
- `melos`
- `misskey`
- `n8n`
- `pana.tests.json-output`
- `pana.tests.usage`
- `pana`
- `peertube`
- `protoc-gen-dart`
- `quarkdown`
- `quartoMinimal`
- `quarto`
- `r2modman`
- `redisinsight`
- `rstudio-server`
- `rstudio.tests.rstudio-server` = `rstudio-server.tests.rstudio-server`
- `rstudioServerWrapper`
- `rstudioWrapper`
- `rstudio`
- `rustdesk-flutter`
- `serverpod_cli`
- `shopware-cli`
- `snis-unwrapped`
- `snis`
- `unsure`
- `vaultwarden-webvault.tests.postgresql`
- `vaultwarden-webvault.tests.sqlite-backup`
- `vaultwarden-webvault.tests.sqlite`
- `vaultwarden-webvault`
- `vikunja-desktop`
- `vikunja.tests.vikunja`
- `vikunja`
- `vscode-runner`
- `zammad`
