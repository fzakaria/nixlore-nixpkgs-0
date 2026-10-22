From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Thu, 22 Oct 2026 14:11:21 +0000
Message-ID: <571896.c6342865351@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-6342865351
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nixpkgs-review` on x86_64-linux with this PR's changes (cef-binary 156.0.7) on top of current master:

- ✅ 57 packages built, including `jetbrains.jcef`/`jetbrains.jdk` (21 and current), `obs-studio` with its plugins, `graphite`, `bolt-launcher` and `linux-wallpaperengine`
- ❌ 6 obs plugins (`obs-advanced-masks`, `obs-dvd-screensaver`, `obs-noise`, `obs-retro-effects`, `obs-stroke-glow-shadow`, `obs-source-switcher`) fail with `-Werror`, the same way on current master (40bfa344), so they're unrelated to this change
- ⏩ `animeko` is marked broken

I also tested sable-desktop (#573087) against 156.0.7 with a real account: login, decrypting encrypted history, messages, voice messages and a voice call all work, with hardware GPU acceleration.

Full report
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `2df153c627cecee808cec040d5b8e0bd687d8d1b`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- animeko

  ❌ 6 packages failed to build:

- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-source-switcher

  ✅ 57 packages built:

- cef-binary
- graphite
- jetbrains.jcef-21
- jetbrains.jdk-21
- jetbrains.jcef
- bolt-launcher
- jetbrains.jdk
- obs-studio
- obs-studio-plugins.distroav
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio-plugins.obs-vnc
- linux-wallpaperengine
- obs-studio-plugins.obs-vkcapture
