From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: take meta.mainProgram from the compiler, not the wrapper name
Date: Mon, 07 Dec 2026 08:22:34 +0000
Message-ID: <598641.c7476149946@nixpkgs.nixlore.dev>
In-Reply-To: <598641@nixpkgs.nixlore.dev>
References: <598641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598641#issuecomment-7476149946
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we get some information about why this change is needed

`name` is the wrapper's package name, and it also sets `pname`.  Only the stdenvs pass it, and none of the names they pass is a program the wrapper installs:

- FreeBSD passes `freebsd-cc`, so `lib.getExe stdenv.cc` is `.../bin/freebsd-cc`, which doesn't exist.  The wrapper installs `clang`, which is what `ccName` gives.
- The Linux bootstrap stages pass `bootstrap-stage1-gcc-wrapper` and so on.  Since #412768 this goes into `NIX_MAIN_PROGRAM`, which is why this PR rebuilds the stdenv.
- The native stdenv passes `cc-native`.

> Presumably the condition was put there for a reason in the past

It came in with #235610 for #235585 (gnat).  gnat passes `name = "gnat"` to the unwrapped gcc, not to the wrapper, so it gets `gnat` from `ccName`.
