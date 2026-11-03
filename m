From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [RFC] darwin.mkAppleDerivation: reduce closure size, meson: add mesonMinimal, python3: add withZlib flag
Date: Tue, 03 Nov 2026 17:12:31 +0000
Message-ID: <582736.c6610566888@nixpkgs.nixlore.dev>
In-Reply-To: <582736@nixpkgs.nixlore.dev>
References: <582736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582736#issuecomment-6610566888
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin intentionally does not use python3Minimal in the stdenv bootstrap. It builds Python once and reuses it for everything that needs Python (e.g., LLVM’s test suite and Meson). If we can reduce the number of dependencies that Python takes, I’d prefer to do that rather than to introduce another build of Python into the bootstrap.

See: the definition of `python3-bootstrap` at https://github.com/NixOS/nixpkgs/blob/22518694d0825ec85246cf2fc3e72cf6ce4e5ff1/pkgs/stdenv/darwin/default.nix#L594-L602
