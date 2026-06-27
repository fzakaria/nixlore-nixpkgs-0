From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sat, 27 Jun 2026 17:11:27 +0000
Message-ID: <535735.rc3486445293@nixpkgs.nixlore.dev>
In-Reply-To: <535735.patch.77d4a63b9e7d@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.patch.77d4a63b9e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3486445293
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/glibc-resolution-cache/default.nix b/pkgs/test/glibc-resolution-cache/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +# .note.nixos.ldcache note, the patched loader must resolve the dependency
> +# straight from the note without searching the decoys; a binary without the
> +# note (run under the same loader) must still search them; and LD_LIBRARY_PATH
> +# must still override the cached path. The loader's behaviour is observed via
> +# LD_DEBUG=libs, so no ptrace is required in the build sandbox.
> +#
> +# The program is compiled against the normal glibc and only its interpreter and
> +# libc are pointed at the patched glibc, so this test does not rebuild stdenv.

If we're going to have tests for this (yay! good!), I'd like to see a non-very-contrived example: can we just use the actual built stdenv instead of hacking around not wanting to build things?
