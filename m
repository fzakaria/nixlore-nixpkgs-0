From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider-chat: ImportError: cannot import name '_imaging' from 'PIL'
Date: Sat, 27 Sep 2025 14:42:11 +0000
Message-ID: <437839.c3341831360@nixpkgs.nixlore.dev>
In-Reply-To: <437839@nixpkgs.nixlore.dev>
References: <437839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437839#issuecomment-3341831360
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If aider uses the python in the shell, if you modify the derivation to add a makewrapper to add a pythonpath the python used directly by aider, then this would force aider to use the nix python, correct ?

Yes, that's correct.

> The problem becomes if aider wants access to something that isnt in the nix derivation. Im still not clear on why that would be the case though.

This is the important part. Aider is designed to do something called "tool use". For example you ask it it develop a feature and have it configured to call tests/linters or some executables. Aider does this by using `subprocess` from it's own process. So an integral part of aider is that this subprocess call has access to everything from the shell that it has launched from. If you just override `PYTHONPATH` this now breaks if you don't python packages from the parent environment can break aider (as this bug report shows).
