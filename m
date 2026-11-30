From: "darkyzhou" <darkyzhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: fix loongarch64-linux build
Date: Mon, 30 Nov 2026 16:30:45 +0000
Message-ID: <591421.c7284787362@nixpkgs.nixlore.dev>
In-Reply-To: <591421@nixpkgs.nixlore.dev>
References: <591421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591421#issuecomment-7284787362
X-GitHub-Login: darkyzhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this is related to LoongArch Electron builds having [`link_pulseaudio = true`](https://github.com/darkyzhou/electron/blob/a6e85a3c0e9ff8fd4508a9b6f31d1cd47d006aa0/build/args/release.gn#L40)?

Yes, that's the cause.

In `electron-loong64`, `link_pulseaudio = true` was carried over from the distro Chromium build flags we originally based `build/args/release.gn` on. Unlike upstream Electron, which leave it at the default `false` and `dlopen()` `libpulse.so.0`, my loong64 build ends up with a `DT_NEEDED` entry for `libpulse.so.0`.

I'll drop `link_pulseaudio = true` and audit the other extra GN flags against upstream Electron for future `electron-loong64` releases. In the meantime, I think adding `libpulseaudio` to `buildInputs` on `loongarch64-linux` here makes sense to unbreak existing VSCodium releases.
