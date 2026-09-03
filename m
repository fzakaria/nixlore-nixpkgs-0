From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/mautrix-*:_Synapse_fails_to_start_on_first_boot_?= =?utf-8?q?=E2=80=94_appservice_registration_file_is_wired_in_before_the_b?= =?utf-8?q?ridge_creates_it?=
Date: Thu, 03 Sep 2026 11:11:46 +0000
Message-ID: <559433.c5524821659@nixpkgs.nixlore.dev>
In-Reply-To: <559433@nixpkgs.nixlore.dev>
References: <559433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559433#issuecomment-5524821659
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correcting my own reproducer, before anyone else trips over it.

The `timeout=240` I gave is too tight. Synapse reaches the config-loading step at roughly 210-220s, so the assertion fires with about twenty seconds to spare — and on a slower or more loaded machine the test times out during Synapse's `preStart` (generating the signing key) and shows nothing at all. That looks like an unreproducible report rather than the bug. Use `timeout=600`.

With the longer timeout the failure is also clearer than I first described: it is not a single failed start, the unit loops. In a 600s run it reached `restart counter is at 5` before the test gave up.

```
[207.8] synapse_homeserver: FileNotFoundError: [Errno 2] No such file or directory:
        '/var/lib/mautrix-telegram/telegram-registration.yaml'
[209.9] systemd[1]: matrix-synapse.service: Failed with result 'exit-code'
[210.3] systemd[1]: matrix-synapse.service: Scheduled restart job, restart counter is at 1
[284.7] systemd[1]: matrix-synapse.service: Scheduled restart job, restart counter is at 2
[363.7] systemd[1]: matrix-synapse.service: Scheduled restart job, restart counter is at 3
[564.1] systemd[1]: matrix-synapse.service: Scheduled restart job, restart counter is at 5
```

At least once in that run, the log shows Synapse getting well past database setup before failing:

```
synapse.storage.prepare_database: [main] Schema now up to date
synapse.config.appservice: [main] Failed to load appservice from
  '/var/lib/mautrix-telegram/telegram-registration.yaml'
```

I did not check whether every restart reaches the same point — I only confirmed it for the sequence quoted above. If the pattern does hold for each cycle, Synapse would be healthy right up to the point where it reads the appservice file the bridge has not written yet, and would keep restarting until the bridge does; I'm inferring that from the one sequence I confirmed, not from tracing every cycle.

Same revision as above (`a3116115851d68b8952a2a4221cc25a84e56b532`, `nixos-26.05`), same configuration, `x86_64-linux`. Still `mautrix-telegram` only.

---

Disclosure: this comment was drafted with LLM assistance (Claude Opus 5, via Claude Code). The run it reports was done on my machine and the log above is from it.
