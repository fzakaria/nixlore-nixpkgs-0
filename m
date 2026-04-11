From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: hangs on start, "GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium."
Date: Sat, 11 Apr 2026 14:49:53 +0000
Message-ID: <508375.c4229616421@nixpkgs.nixlore.dev>
In-Reply-To: <508375@nixpkgs.nixlore.dev>
References: <508375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508375#issuecomment-4229616421
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce the same issue with other Qt apps (same warning message + no UI appearing), so it's not unique to just nextcloud.

`anki`:

```sh
$ nix run nixpkgs#anki
Starting Anki 25.09.2...
2026-04-11 10:47:19,493:INFO:aqt.mediasrv: Serving on http://127.0.0.1:40459
Qt warning: GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium.
```

`jellyfin-desktop` (from its log file):

```text
2026-04-11 10:48:29.977 [info] unknown @ 0 - Starting Jellyfin version: 2.0.0 build date: 1980-01-01
2026-04-11 10:48:29.977 [info] unknown @ 0 -   Running on: NixOS 26.05 (Yarara) [6.18.21] arch x86_64
2026-04-11 10:48:29.977 [info] unknown @ 0 -   Qt Version: 6.10.2 [x86_64-little_endian-lp64]
2026-04-11 10:48:30.337 [warning] unknown @ 0 - GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium.
```

I'm running on nixos-unstable and using Niri.
