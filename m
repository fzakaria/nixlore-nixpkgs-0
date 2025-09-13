From: "jmberg" <jmberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: include dir / idirafter ordering confusion
Date: Sat, 13 Sep 2025 14:38:42 +0000
Message-ID: <442465.c3288473480@nixpkgs.nixlore.dev>
In-Reply-To: <442465@nixpkgs.nixlore.dev>
References: <442465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442465#issuecomment-3288473480
X-GitHub-Login: jmberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I used that to see what it's passing. I'm not at the computer right now, but I can add the output later if desired.

As for what it _should_ be passing, I'm not sure. I didn't find documentation for clang on the include order, but GCC documents it:

https://gcc.gnu.org/onlinedocs/gcc/Directory-Options.html

Going by that, given that system dirs are 5th in the list and `-isystem` are 4th, it would seem that the clang wrapper should append the nix store dirs (that are meant to be treated as system dirs) with `-isystem`, but IIRC it appends them with `-idirafter`. Appending with `-isystem` would put them after the user's `-isystem` specification, as it should be per GCC's list.

But honestly I don't know. I'd expect some thinking and experimentation went into the current behaviour that I'm not aware of.
