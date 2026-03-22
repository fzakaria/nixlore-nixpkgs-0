From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Sun, 22 Mar 2026 19:29:24 +0000
Message-ID: <478907.r3988502515@nixpkgs.nixlore.dev>
In-Reply-To: <478907@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#pullrequestreview-3988502515
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine on darwin, but a header included by zed-editor fails to find gio from glib eventhough it's in the zed-editor buildInputs:
```
zed-editor>   cargo:warning=In file included from /nix/store/wrx5m9x5z1bndfg85w6fiv1w6fr4zhjz-livekit-libwebrtc-137-unstable-2026-03-12-dev/include/modules/desktop_capture/desktop_capture_metadata.h:15,
zed-editor>   cargo:warning=                 from /nix/store/wrx5m9x5z1bndfg85w6fiv1w6fr4zhjz-livekit-libwebrtc-137-unstable-2026-03-12-dev/include/modules/desktop_capture/desktop_capturer.h:26,
zed-editor>   cargo:warning=                 from ./include/livekit/desktop_capturer.h:20,
zed-editor>   cargo:warning=                 from src/desktop_capturer.cpp:17:
zed-editor>   cargo:warning=/nix/store/wrx5m9x5z1bndfg85w6fiv1w6fr4zhjz-livekit-libwebrtc-137-unstable-2026-03-12-dev/include/modules/portal/xdg_session_details.h:14:10: fatal error: gio/gio.h: No such file or directory
zed-editor>   cargo:warning=   14 | #include <gio/gio.h>
zed-editor>   cargo:warning=      |          ^~~~~~~~~~~
zed-editor>   cargo:warning=compilation terminated.
```
Edit: that's an issue in the webrtc-sys crate which tries to be "smart" by using the system's absolute glib path instead of pkg-config...

https://github.com/livekit/rust-sdks/blob/e96d7c2adbff9ad7f9ed6519b776c9557ee65a24/webrtc-sys/build.rs#L428-L452

Edit 2: fixed by patching in the correct header paths
