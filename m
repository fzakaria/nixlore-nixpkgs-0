From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 15 Sep 2025 10:04:10 +0000
Message-ID: <442652.c3291379900@nixpkgs.nixlore.dev>
In-Reply-To: <442652@nixpkgs.nixlore.dev>
References: <442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442652#issuecomment-3291379900
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding `libtommath` to `buildInputs` fixes that but produces different errors:

That's because Tcl/Tk 9.0 isn't supported by Python <3.12 Tkinter at all.

- https://github.com/python/cpython/issues/112672
- https://github.com/python/cpython/pull/112681

Also, regarding the missing `libtommath` header:

- https://github.com/python/cpython/issues/103839
- https://github.com/python/cpython/pull/103842

Tkinter tests are still not completely passing with Tcl/Tk 9.0 in the current version of the upcoming Python 3.14, even though this is currently being worked on, from what I can tell.

I opened https://github.com/NixOS/nixpkgs/pull/442184 a few days ago to temporarily revert to building with Tcl/Tk 8.6 and to enable tests to hopefully catch Tcl/Tk incompatibilities like this in the future.
