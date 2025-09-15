From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 15 Sep 2025 15:58:26 +0000
Message-ID: <442652.c3292887212@nixpkgs.nixlore.dev>
In-Reply-To: <442652@nixpkgs.nixlore.dev>
References: <442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442652#issuecomment-3292887212
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@thunze](https://github.com/thunze): Thank you very much. I take it that this is supposed to be a stop-gap measure and not a permanent solution.?

Sort of. In my opinion—and I'm not part of the Python team, so I can really only speak for myself here—it would be best to build Tkinter with Tcl/Tk 9.0 only for Python versions which officially support Tcl/Tk 9.0, or where at least the test suite passes. Especially test fixes are likely to be backported to earlier Python versions, though, as has been the case with the PRs I linked in my earlier comment.

> Meaning that with _Tkinter_ dropping support for 3.11

Not sure what you mean here, sorry. Tkinter is part of the Python project and is not versioned separately.

> we'd need to either drop _Tkinter_ as a dependency (if at all possible, didn't look into it yet), or move to Python 3.12 (which is preferable anyway).

Moving to Python 3.12 is probably the way forward here, for the reasons @eclairevoyant and @emilazy already stated.
