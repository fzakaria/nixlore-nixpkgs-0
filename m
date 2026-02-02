From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdenlive
Date: Mon, 02 Feb 2026 04:32:29 +0000
Message-ID: <483540.c3832857126@nixpkgs.nixlore.dev>
In-Reply-To: <483540@nixpkgs.nixlore.dev>
References: <483540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483540#issuecomment-3832857126
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a temporary workaround:
```nix
# Temporary fix, remove when https://github.com/NixOS/nixpkgs/issues/483540 is closed.
# Completely disables the `shaderc` feature that was broken by https://github.com/NixOS/nixpkgs/pull/477464.
nixpkgs.overlays = [
  (final: prev: {
    ffmpeg-full = prev.ffmpeg-full.override { withShaderc = false; };
  })
];
```

If you don't need `shaderc` support in `ffmpeg`, this just disables it everywhere since it seems like https://github.com/NixOS/nixpkgs/pull/477464 broke it.
