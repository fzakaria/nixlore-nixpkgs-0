From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mismatch between build-time and runtime for some Emacs builtin packages
Date: Tue, 06 Oct 2026 11:07:07 +0000
Message-ID: <483425.c6014912571@nixpkgs.nixlore.dev>
In-Reply-To: <483425@nixpkgs.nixlore.dev>
References: <483425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483425#issuecomment-6014912571
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is the simple but not so general solution of depending on the external version if it's known to be newer than the built-in (still not trivial because comparing versions is hard: `pkgs.emacs.pkgs.editorconfig.version` is 20260118.718, is that newer or older than the 0.11.0 bundled with Emacs 31.1?).

Fortunately, this should be fixed by #570836.

Still, it is probably tricky to figure out if the builtin package is newer than an external one.  For example, the builtin package `Version: 1.2.3` can be inaccurate: it is possible there are changes which is not part of version 1.2.3 but will be included in the next version.  (Just thinking out loud, I have not checked if there are examples of this.)

[1]: https://github.com/melpa/package-build/
