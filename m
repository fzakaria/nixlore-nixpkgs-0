From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/mautrix-*:_Synapse_fails_to_start_on_first_boot_?= =?utf-8?q?=E2=80=94_appservice_registration_file_is_wired_in_before_the_b?= =?utf-8?q?ridge_creates_it?=
Date: Sun, 15 Nov 2026 22:11:31 +0000
Message-ID: <559433.c6902200374@nixpkgs.nixlore.dev>
In-Reply-To: <559433@nixpkgs.nixlore.dev>
References: <559433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559433#issuecomment-6902200374
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction to my report and both comments above: the restart loop came from my reproducer, not from the module.

With only `enable` and the environment file set, the bridge never starts. Its `preStart` stops with `homeserver.address not configured`, so the registration file is never written and Synapse fails on every restart.

With the bridge configured, the same test (with `timeout=600`) passes. The configuration changes: `homeserver.address = "http://localhost:8008"`; `homeserver.domain` and Synapse's `server_name` set to `matrix.test` (on 21 Sep, with `domain = "example.com"`, the bridge stopped with `homeserver.domain not configured`); and the environment file using `MAUTRIX_TELEGRAM_TELEGRAM_API_ID`/`_HASH` instead of `TELEGRAM_API_ID`/`_HASH`. Synapse fails once on first boot with the same `FileNotFoundError`, systemd restarts it, the bridge writes the registration file, and Synapse comes up on the second try (`NRestarts=1`; the bridge has `NRestarts=0`). Same revision `a3116115851d`, NixOS VM test on Nix 2.35.1 under WSL2, run on 21 Sep and again on 1 Oct.

What remains is one failed start on first boot, not a loop. The `mautrix-whatsapp` run in my second comment used the same incomplete configuration, so it shows nothing either way, and I have not rerun it.

Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code). The VM runs behind it were done locally by me and I'm accountable for the claims in it.
