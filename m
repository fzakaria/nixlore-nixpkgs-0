From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 7.1.5.4332 -> 7.2.1.5760, fix missing libuuid and trim the FHS environment
Date: Fri, 02 Oct 2026 08:54:44 +0000
Message-ID: <568883.c5948580585@nixpkgs.nixlore.dev>
In-Reply-To: <568883@nixpkgs.nixlore.dev>
References: <568883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568883#issuecomment-5948580585
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @novalkun, nice catch!

- Now uses `util-linux.lib`, so only the `lib` output is linked — no extra binaries.
- Kept the window match as a substring: turns out the title is `Zoom Workplace - <account>` once you're signed in, so exact match would have broken there.
- Also trimmed `stdenv.cc.cc` → `.lib` while I was in there (~295 MiB off the FHS closure).

`nixosTests.zoom-us` is green, and a full meeting on a real NixOS/Wayland desktop works fine.

Would you mind taking another look?
