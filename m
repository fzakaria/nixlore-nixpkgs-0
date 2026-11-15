From: "zah" <zah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash on aarch64-darwin: local LC_ALL restoration SIGSEGVs in CoreFoundation after fork
Date: Sun, 15 Nov 2026 23:33:34 +0000
Message-ID: <570561.c6903239197@nixpkgs.nixlore.dev>
In-Reply-To: <570561@nixpkgs.nixlore.dev>
References: <570561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570561#issuecomment-6903239197
X-GitHub-Login: zah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened #588798, which builds bash with `--disable-nls` on Darwin. bash then no longer links CoreFoundation. With the same `bashNonInteractive` on nixos-26.05 (aarch64-darwin, macOS 26.5.1), an `$(LC_ALL=C …)`-heavy test script failed 16 of 22 runs before the change and 0 of 12 after it. The crash stack matches the one reported here.
