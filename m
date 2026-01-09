From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.lomiri: Drop named arguments in retry call
Date: Fri, 09 Jan 2026 23:57:24 +0000
Message-ID: <478555.c3731047555@nixpkgs.nixlore.dev>
In-Reply-To: <478555@nixpkgs.nixlore.dev>
References: <478555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478555#issuecomment-3731047555
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpds That output unfortunately isn't telling me much, just that the `desktop-appinteractions` suite ran to completion. If you're running `nixosTests.lomiri` with >1 `--max-jobs`, then it's prolly stuck in one of the *other* suites:

```
nix-repl> builtins.attrNames nixosTests.lomiri
[
  "desktop-appinteractions"
  "desktop-ayatana-indicator-bluetooth"
  "desktop-ayatana-indicator-datetime"
  "desktop-ayatana-indicator-display"
  "desktop-ayatana-indicator-network"
  "desktop-ayatana-indicator-power"
  "desktop-ayatana-indicator-session"
  "desktop-ayatana-indicator-sound"
  "desktop-basics"
  "greeter"
  "keymap"
]

```

Running them with `--max-jobs 1` so their log outputs don't get mixed up would help.
