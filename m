From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use default python3 for kluctl
Date: Thu, 16 Oct 2025 22:33:10 +0000
Message-ID: <452519.c3413124937@nixpkgs.nixlore.dev>
In-Reply-To: <452519@nixpkgs.nixlore.dev>
References: <452519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452519#issuecomment-3413124937
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@netthier re: holding things wrong: I mean that it's customary for nixpkgs to patch software to run with what's supplied from nixpkgs even though it might not be the officially supported.

The only thing kluctl does with Python is Jinja2 templating which at this point is pretty "Python unbound". 
As mentioned by @codablock who's authored most of kluctl:
> Well, the version you see in Nix is tested properly…that’s basically all about it :)
> In theory, it should work with more recent versions. It’s not demanding much of Python, it must basically only be compatible to the Jinja2 version used.

The benefit of using python3 instead of python310 is a smaller closure for end users, no downsides. It doesn't matter which Python version is EOL or not when you live in reality. It's another huge dependency or one you've already got. You're either bringing another Python interpreter + deps into store, or you don't.

The adantage of merging this is that we use the Python version which every package and their uncle uses and since I've got personal messages (quoted here) from the author of the package explaining the "versioning" I don't see a downsides. "Potential breakage" is what unstable is for, and the authors message can be interpreted as "breakage highly unlikely".

What's the motivation for using an explicit Python while most of the ecosystem in nixpkgs just sticks with python3?
