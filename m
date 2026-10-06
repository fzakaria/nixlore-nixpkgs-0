From: "jtrv" <jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: order service after graphical-session.target
Date: Tue, 06 Oct 2026 17:35:35 +0000
Message-ID: <570772.c6021879603@nixpkgs.nixlore.dev>
In-Reply-To: <570772@nixpkgs.nixlore.dev>
References: <570772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570772#issuecomment-6021879603
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie it's an actual issue I experienced on my machine. Espanso failed after login on most boots, and could exhaust its restart limit, then I would have to restart it by hand.

Environment:
- NixOS unstable
- `services.espanso.enable = true`
- `pkgs.espanso-wayland` (2.4.0)
- niri 26.04 started through `niri-session`
  - (`niri.service`, `Type=notify`, ordered `Before=graphical-session.target`)

Because the unit only has `WantedBy=graphical-session.target`, systemd adds an implicit `Before=graphical-session.target`, so espanso starts in parallel with niri. Here's logs from one affected boot, espanso started 4 ms before niri:

```
Aug 26 13:20:20.472180 systemd[1819]: Started Espanso daemon.
Aug 26 13:20:20.476466 systemd[1819]: Starting A scrollable-tiling Wayland compositor...
```

The worker panicked because there is no compositor socket yet, systemd restarted it, and it exhausted its limit before niri was up:

```
[worker(2319)] [ERROR] thread 'detect thread' panicked at 'called `Result::unwrap()` on an `Err` value: NoCompositor': espanso-detect/src/evdev/sync/wayland.rs:42
espanso.service: Start request repeated too quickly.
espanso.service: Failed with result 'start-limit-hit'.
```

14/16 boots before I applied the local fix logged the `NoCompositor` panic. 5 of them ended in `start-limit-hit`, which required the manual `systemctl --user restart espanso`.

I've had 0 panics across 10 boots since I applied the same `after`/`partOf` lines as an override.

The bug happens when the compositor is a user service started alongside `graphical-session.target`. Otherwise if the compositor already runs before the target is started (e.g. launched directly by the display manager or a TTY) the current order works, which is probably why #463783 was enough for most people.
