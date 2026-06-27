From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gcc: update to 14.4 and 15.3, cleanup patches on darwin
Date: Sat, 27 Jun 2026 10:40:46 +0000
Message-ID: <531338.c4816831720@nixpkgs.nixlore.dev>
In-Reply-To: <531338@nixpkgs.nixlore.dev>
References: <531338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531338#issuecomment-4816831720
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything builds with the current revision. Tested building `stdenv`, `stdenvNoCC`, `gcc`, `gccNGPackages_15.gcc`, `gfortran`, and `python3Packages.numpy` on all `aarch64-linux`, `aarch64-darwin`, `x86_64-linux`. `numpy` fails to build on `aarch64-darwin` because of a patch failing to apply, but this is an unrelated error, and `openblas` still builds, which requires `gfortran`. 

Note, all these changes were tested with `--option substitute false`, it seems that some builds are poisoned or something in the cache, so that it breaks with the error that caused #532074 to get reverted, especially on `aarch64-linux`.
