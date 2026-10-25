From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsi686Linux.sqlite
Date: Sun, 25 Oct 2026 01:20:34 +0000
Message-ID: <565107.c6391872303@nixpkgs.nixlore.dev>
In-Reply-To: <565107@nixpkgs.nixlore.dev>
References: <565107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565107#issuecomment-6391872303
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this turns out to be https://github.com/NixOS/nixpkgs/issues/24016

i was able to _build_ pkgsi686Linux.sqlite by added cflags to stdenv: `-D_FILE_OFFSET_BITS=64` and disabling tcl's `fts` feature (because it uses APIs that don't check for that glibc flag?).

so this is largely not an issue with the packaging of sqlite itself, except that it would be lessened if there was an easier way to build sqlite without tcl (say `sqlite.override { withTcl = false; }`).
