From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs (cross-compile)
Date: Mon, 27 Jul 2026 03:17:53 +0000
Message-ID: <543641.c5086923187@nixpkgs.nixlore.dev>
In-Reply-To: <543641@nixpkgs.nixlore.dev>
References: <543641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543641#issuecomment-5086923187
X-GitHub-Login: kataokatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the breakage, and sorry for the slow response — I was tagged here when
you filed this on July 19 but only saw it today.

This is a regression from #536002, which I authored. I did not consider
cross-compilation when I made that change.

That PR changed `configureScript` to `"${python.interpreter} configure.py"`.
`python.interpreter` is the hostPlatform interpreter, so when cross-compiling it
is an aarch64 binary that cannot be executed on the build platform, which is the
`Exec format error` in your log.

The code it replaced used `python.executable`, which is a bare basename
(`python3.13`), so it was resolved through `PATH`. `python` is listed in
`nativeBuildInputs`, where splicing substitutes the `buildPackages` variant, so
`PATH` contained the build-platform interpreter and cross-compilation worked.

Fix in #546154: use `python.pythonOnBuildForHost.interpreter`, which refers
to the same derivation that `nativeBuildInputs` puts on `PATH`.

Stable 26.05 is affected as well, through the backport in #536227, so the fix
will need a backport to `staging-26.05`.
