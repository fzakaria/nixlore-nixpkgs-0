From: "otakutyrant" <otakutyrant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-clipboard-rs: 0.9.3 -> 0.9.4
Date: Sat, 03 Oct 2026 09:36:20 +0000
Message-ID: <567758.c5967836020@nixpkgs.nixlore.dev>
In-Reply-To: <567758@nixpkgs.nixlore.dev>
References: <567758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567758#issuecomment-5967836020
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `v0.9.4` on x86_64-linux under Sway against the real-world regression fixed by upstream PR [YaLTeR/wl-clipboard-rs#84](https://github.com/YaLTeR/wl-clipboard-rs/pull/84).

The reproducer has Elephant running `wl-paste --watch echo clipboard-changed` while `wl-copy` serves a PNG whose decoded size is 13.34 MiB. With Nixpkgs' current `wl-copy` 0.9.3, the abandoned watcher transfer produces `EPIPE`, `wl-copy` exits, and Clipcat cannot reliably finish receiving the image. With `wl-copy` 0.9.4 and the same watcher active, the clipboard was still advertised as `image/png` after two seconds and Clipcat could receive it.

I also ran the upstream `cargo test --all` suite at tag `v0.9.4`: 42 unit tests and 18 documentation tests passed, including `tests::copy::copy_large_epipe`.

This package update fixes a reproducible user-visible clipboard loss for large transfers.
