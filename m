From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.uv`
Date: Wed, 27 Aug 2025 19:54:39 +0000
Message-ID: <437625.c3229558500@nixpkgs.nixlore.dev>
In-Reply-To: <437625@nixpkgs.nixlore.dev>
References: <437625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437625#issuecomment-3229558500
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just realised that you're building for `pkgsi686Linux`, which is a 32bit x86 platform? This means a 32bit rustc compiler is being used, and the uv build does consume more than 4GB of RAM, so this will fail.
Your best bet is to try cross-compilation I think:
https://nix.dev/tutorials/cross-compilation.html

This seems to be what the astral pipeline does to build its i686-linux binary:
https://github.com/astral-sh/uv/blob/7d4957133699f4180451bb66f86da602394bbd2c/.github/workflows/build-binaries.yml#L309

You could also perhaps try `nix-build -A pkgsCross.gnu32.uv`?
