From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: pkgsStatic.postgresql fails to build since #428430
Date: Thu, 07 Aug 2025 18:35:18 +0000
Message-ID: <429535.c3165322629@nixpkgs.nixlore.dev>
In-Reply-To: <429535@nixpkgs.nixlore.dev>
References: <429535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429535#issuecomment-3165322629
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `compiler-rt-libc` difference is a red herring, and in fact the outputs are bit-for-bit identical except for the symlink from dev to out. The actual cause of the issue appears to be that `NIX_CFLAGS_LINK = " -static"` is passed again, running into https://github.com/NixOS/nixpkgs/issues/177129 during the configure tests. Of course I would expect it to fail with the same error as `libpq` (trying to link a shared library with `-static`, and failing due to the wrong crtbegin being linked in) if it got past that point.
