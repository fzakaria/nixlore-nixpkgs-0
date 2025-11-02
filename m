From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix darwin env regression by disabling singleBinary
Date: Sun, 02 Nov 2025 03:55:46 +0000
Message-ID: <457703.c3477418258@nixpkgs.nixlore.dev>
In-Reply-To: <457703@nixpkgs.nixlore.dev>
References: <457703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457703#issuecomment-3477418258
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, neither Homebrew nor MacPorts enables single-binary.

OTOH, they also don’t build with `--disable-nls`, and the linked bug report claims:

> Since normally, on macOS, GNU packages are built with NLS enabled,
> the 'env' program will still be linked against CoreFoundation.

Does this reproduce with Homebrew’s formula with the patch applied? I am wondering if this is WONTFIX territory and we should just not be passing `--disable-nls` in the first place.
