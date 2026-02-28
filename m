From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Sat, 28 Feb 2026 10:45:56 +0000
Message-ID: <493934.c3976974740@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3976974740
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I  can tell the problem is in the package management of `util-linux` upstream.  It's producing a `pam_lastlog2.so` that doesn't link against `libpam.so`

The meson builder for `util-linux` doesn't have the bug. but IDK if we can switch to it due to bootstrapping reasons (meson depends on python; python depends on util-linux)

So we'll have to fix the autotools files of  util-linux. It's a bug in their build system setup
