From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypy3: why do we not include `python` and `python3` binaries?
Date: Fri, 22 Aug 2025 03:03:17 +0000
Message-ID: <435752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435752
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `pypy3` only includes `pypy3.x` and `pypy3` binaries, with no `python3` or `python` binaries. This is in contrast to PyPy's [official tarballs](https://pypy.org/download.html) (and [the script which generates them](https://github.com/pypy/pypy/blob/py3.11/pypy/tool/release/package.py)), which do.

The lack of these binaries forces any packages wishing to support PyPy to use `${python.interpreter}` rather than just invoking `python` from `PATH`; this would be fine if it was expected, but when this isn't a requirement of upstream PyPy, it seems like it's making things unnecessarily more difficult.

Note that we're currently installing PyPy's binaries manually instead of using any upstream scripts, which explains the deviation.

Maintainer pings: @andersk @FliegendeWurst

---
GitHub: https://github.com/NixOS/nixpkgs/issues/435752
