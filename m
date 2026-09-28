From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: use macros from autoconf-archive for gcc 16
Date: Mon, 28 Sep 2026 23:38:34 +0000
Message-ID: <568002.c5880761433@nixpkgs.nixlore.dev>
In-Reply-To: <568002@nixpkgs.nixlore.dev>
References: <568002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568002#issuecomment-5880761433
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch https://github.com/NixOS/nixpkgs/blob/81a3b1f4c056faee32dd1a52c66ee28515779aab/pkgs/by-name/mo/mosh/package.nix#L63-L66 from upstream's master bumps the minimum C++ version from 11 to 17 for newer protobufs. However, this always adds `-std=gnu++17` because mosh packages an old m4 https://github.com/mobile-shell/mosh/blob/decd9b705eb81626f694335b8d5940538beb06da/m4/ax_cxx_compile_stdcxx.m4 

To me it seems that removing the old m4 postPatch and getting it from `autoconf-archive` will result in using the compiler's default C++ version, unless that is older than C++17. What do you think?
