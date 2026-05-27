From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Wed, 27 May 2026 05:06:18 +0000
Message-ID: <519655.c4551470882@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#issuecomment-4551470882
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry this took so long! I've been unexpectedly busy recently.

Force-pushed a rework. V3 is back to the `DYNACONF_*` strategy, but this time with lowercase suffixes (which fixes the case bug @rhoriguchi caught). I also added explicit `@`-converter tokens for every value type, so type dispatch is unambiguous regardless of value content.

Secrets are also now first-class via `_secret` markers + systemd `LoadCredential=`. I wasn't able to use the `lib.utils.genJqSecretsReplacement` util that many other (e.g. immich) modules use (since it targets json instead of environment variables). But I was able to scrape out the important logic and use the `pkgs.replace-secret` util to still implement secrets relatively cleanly.

`listenPort` is now fully replaced by `settings.general.port` via `mkRenamedOptionModule`. This also fixes a preexisting bug where the declarative port was not reflected in the UI.

Tests are now pretty comprehensive at this point too. They test the default config, a declared config with settings of every value type and depth, and a `config.yaml` mutation subtest to prove that the declared values override file contents on restart.
