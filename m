From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Thu, 27 Nov 2025 23:32:29 +0000
Message-ID: <465340.c3587495275@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3587495275
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next up on the unsupported platform train:

```console
error: Package ‘extra-cmake-modules-6.20.0’ in /nix/store/fi34ykyh08vbx3sdnabip7x7s06w3bg1-source/pkgs/kde/frameworks/extra-cmake-modules/default.nix:6 is not available on the requested hostPlatform
```

I slapped a `++ lib.platforms.darwin` on mkKdeDerivation (probably not the right place) to get past and verified that it's the last one. After that the build succeeds ~and I see the same ERROR:service_utils.cc Skia Graphite fallback and other output as mio-19.~ and I might be getting a bit further than mio-19? I get a window with logo and forever-spinner, with no exception or obvious error apart from the Skia fallback error which I don't think should be a blocker.

This is on:

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.2`
```

Anything obvious I should run to provide more helpful info?
