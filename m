From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java game not finding dependencies
Date: Thu, 21 Aug 2025 17:07:56 +0000
Message-ID: <435154.c3211437985@nixpkgs.nixlore.dev>
In-Reply-To: <435154@nixpkgs.nixlore.dev>
References: <435154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435154#issuecomment-3211437985
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a package that provides a shared library to your shell basically just amounts forcing the C/C++ compiler to provide `-L${mypackage}/lib` to the linker and `-I${mypackage}/include` to the compiler.
(Check out the value of `NIX_LDFLAGS` and `NIX_CFLAGS_COMPILE` while in your shell)

However, Java doesn't (and shouldn't) respect these flags.

If you want java (or `dlopen` in general) to find your libraries, you could append your `${mypackage}/lib` to the `LD_LIBRARY_PATH` env var (it's a `:`-separated list)

e.g. you could add `env.LD_LIBRARY_PATH = lib.makeLibraryPath [ mypackage1 mypackage2 ];` to your shell definition.
