From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.s390x.python315
Date: Sun, 18 Oct 2026 17:00:38 +0000
Message-ID: <575613.c6252626082@nixpkgs.nixlore.dev>
In-Reply-To: <575613@nixpkgs.nixlore.dev>
References: <575613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575613#issuecomment-6252626082
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's somehow endianness-specific. `pkgsCross.ppc64.python315` also fails while `pkgsCross.aarch64-multiplatform.python315` is fine. Probably the difference is in how `dlopen()` handles incompatible `ELF` files.
