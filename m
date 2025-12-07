From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-hid-bpf: init at 2.2.0-20251121
Date: Sun, 07 Dec 2025 07:23:48 +0000
Message-ID: <466876.r3549095332@nixpkgs.nixlore.dev>
In-Reply-To: <466876@nixpkgs.nixlore.dev>
References: <466876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466876#pullrequestreview-3549095332
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Above all: Have you checked that this actually works? You package udev rules and hwdb files, but ends up installing no `.bpf.o` files, so `$out/lib/firmware/hid/bpf` doesn't exist, and the rest of the search dirs `/usr/local/lib/firmware/hid/bpf`, `/usr/lib/firmware/hid/bpf`, `/lib/firmware/hid/bpf` don't make sense on NixOS.

It is, in general, better to not package something in Nixpkgs than packaging something broken.

One thing to note is that even if you fix these, the "standard" "firmware" directories still don't make sense. On NixOS firmware is compressed and is nowhere to be found in `/lib` or `/usr`. This is a weird historical reasons problem with udev-hid-bpf: https://gitlab.freedesktop.org/libevdev/udev-hid-bpf/-/issues/64 making.
