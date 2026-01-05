From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: fix cross build for windows platforms
Date: Mon, 05 Jan 2026 12:59:31 +0000
Message-ID: <476283.c3710324630@nixpkgs.nixlore.dev>
In-Reply-To: <476283@nixpkgs.nixlore.dev>
References: <476283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476283#issuecomment-3710324630
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that the ideal diff should be:

I did this, except using `lib.systems.equals`, as that seems to be the preferred way.

> And in a separate commit, lib.getExe should be modified such that for windows platforms the stdenv.buildPlatform.extensions.executable extension will be appended automatically.

I thought about this, but I don't think it's a good idea.  `extensions.executable` is not really documented afaict, but I think it's meant to be similar to [EXEEXT in automake](https://www.gnu.org/software/automake/manual/html_node/EXEEXT.html).  Only PE images should have the .exe extension; shell scripts and other #! executables don't have it.  Making it the default is likely to break some things.  It's possible to use it safely here, because we know we're installing an actual executable.

However, windows and cygwin both support executing with the .exe suffix removed, so we can just leave it off altogether here.  I guess in theory you could have a platform where that isn't the case, but I think that's unlikely.
