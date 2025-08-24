From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adios2: build fails on aarch64-darwin
Date: Sun, 24 Aug 2025 22:41:00 +0000
Message-ID: <436510.c3218424447@nixpkgs.nixlore.dev>
In-Reply-To: <436510@nixpkgs.nixlore.dev>
References: <436510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436510#issuecomment-3218424447
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround from the GCC build is because it’s applying wrapper arguments designed for C compilers to the Fortran one because of bootstrapping issues with the way we drive the GCC build system. It shouldn’t be necessary for GFortran. https://github.com/NixOS/nixpkgs/issues/27218 seems like a similar issue: we shouldn’t be passing C hardening flags down to GFortran to begin with, or `env.NIX_CFLAGS_COMPILE` in general really…
