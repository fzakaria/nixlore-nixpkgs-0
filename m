From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmk: compile firmware fails with "Could not find module appdirs!"
Date: Sun, 30 Nov 2025 12:42:37 +0000
Message-ID: <436315.c3592519142@nixpkgs.nixlore.dev>
In-Reply-To: <436315@nixpkgs.nixlore.dev>
References: <436315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436315#issuecomment-3592519142
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or a patch to ignore `appdirs` if found in `requirements.txt`.

This is not really possible, because the code which performs the `requirements.txt` check is actually in `qmk_firmware`: [`lib/python/qmk/cli/__init__.py`](https://github.com/qmk/qmk_firmware/blob/330a8597f8fb136374285d2b52a978e311b46ede/lib/python/qmk/cli/__init__.py#L152-L198).



> can we have `appdirs` added as a dependency of the `qmk` package so that pre-August-2024 QMK versions can be compiled?

Technically that could be possible, but the [`appdirs` module](https://github.com/ActiveState/appdirs) is deprecated by its upstream (although that status is still not properly declared on PyPI), so it's likely to be removed from Nixpkgs at some point.

In fact, that `appdirs` dependency could be considered as a bug in older versions of `qmk_firmware` (the `appdirs` module is not actually used by any code in `qmk_firmware` itself — it was a transitive dependency through `milc`, which switched to the currently maintained `platformdirs` at some point).  The maintainers of those old forks could easily remove `appdirs` from `requirements.txt` if they care about their forks.
