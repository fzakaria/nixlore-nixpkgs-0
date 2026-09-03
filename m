From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/mautrix-*:_Synapse_fails_to_start_on_first_boot_?= =?utf-8?q?=E2=80=94_appservice_registration_file_is_wired_in_before_the_b?= =?utf-8?q?ridge_creates_it?=
Date: Thu, 03 Sep 2026 20:16:41 +0000
Message-ID: <559433.c5531576867@nixpkgs.nixlore.dev>
In-Reply-To: <559433@nixpkgs.nixlore.dev>
References: <559433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559433#issuecomment-5531576867
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I ran the second bridge, and added the baseline the original report was missing.

**`mautrix-whatsapp` fails the same way** on `nixos-26.05`, isolated the same way — four
lines, upstream options only, no module of mine anywhere in the configuration:

```nix
services.matrix-synapse.enable = true;
services.matrix-synapse.settings.server_name = "example.com";
services.matrix-synapse.settings.database.name = "sqlite3";
services.mautrix-whatsapp.enable = true;
```

```
synapse.config.appservice: Failed to load appservice from
    '/var/lib/mautrix-whatsapp/whatsapp-registration.yaml'
FileNotFoundError: [Errno 2] No such file or directory
```

Synapse restarts and fails again; the VM never reaches `multi-user.target`.

**Baseline**, isolated the same way — the same three lines without the bridge: Synapse
starts and stays up, `NRestarts=0`. That is the part I should have included the first
time — without it, a bridge failing is indistinguishable from Synapse being broken on
26.05.

Scope, so nobody over-reads this: **two bridges tested** (`mautrix-telegram`,
`mautrix-whatsapp`), not the ~15 `mautrix-*` modules. I have no evidence about the others.

Disclosure: this comment was drafted with LLM assistance (Claude, via Claude Code). The VM
tests behind it were run locally by me and I'm accountable for the claims in it.
