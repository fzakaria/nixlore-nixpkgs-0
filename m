From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] stdenv: minimal-bootstrap on aarch64-linux
Date: Thu, 19 Mar 2026 20:04:57 +0000
Message-ID: <487398.c4092982633@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398#issuecomment-4092982633
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this onto current staging and fixed a few issues I found while building on aarch64-linux.

The release tarball URL in gcc/4.nix used the `${version}` variable, which on aarch64 resolves to `4.7.4-unstable-2013-05-07` instead of just `4.7.4`, producing a 404 from the GNU mirror. Hardcoded the version in the URL to fix that.

The sed command in make-bootstrap-sources.nix that patches mescc-tools for aarch64 support was missing its target file argument, and the outputHash in bootstrap-sources.nix didn't match the actual output. Fixed both and updated the hash.

After rebasing onto newer staging, gnutar-musl started failing because the `missing` script lacked execute permission after being unpacked by the bootstrap `untar` tool. Added a chmod after unpacking to fix that.

Finally, the darwin CI eval was crashing because gcc/4.nix, gcc/4.cxx.nix, and gcc/glibc.nix had system-specific attrset lookups without fallbacks, which produce uncatchable missing-attribute errors when the CI evaluates minimal-bootstrap on darwin. Fixed by adding `or (throw ...)` fallbacks to make the errors catchable, hardcoding the version in meta.description to avoid forcing the system-dependent value during eval, and correcting meta.platforms from unix to linux.

With these changes the full bootstrap chain builds successfully on aarch64-linux, from hex0-seed all the way through gcc 15.2.0, and the minimal-bootstrap-test passes. I'll give it a test on i686-linux and x86_64-linux as well.
