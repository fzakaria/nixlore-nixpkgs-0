From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gccrs, gcobol, ga68: improve support and package
Date: Thu, 02 Jul 2026 14:27:05 +0000
Message-ID: <507407.c4866830104@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407#issuecomment-4866830104
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting `gcobol: fatal error: cannot read spec file 'libgcobol.spec': No such file or directory` at the moment (rebased on master). How do you invoke gcobol?
> 
> Compare `tests.gcc.gcobol`.

Exactly the way you are in the test. It seems the underlying problem is that we are just no longer build libgcobol? Which is wild. Will have to go over the configure options and see why this is, but I think it's actually as a result of a link to libstdc++ breaking, which causes the autoconf script to deduce that `sizeof(void *) = 0`. Which is just wild. Will investigate further, hopefully will have a fix for you.
