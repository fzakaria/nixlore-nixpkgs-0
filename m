From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnuradio: devShell with pythonEnv overrides gnuradio-companion wrapper
Date: Mon, 11 May 2026 06:52:23 +0000
Message-ID: <518886.c4418203454@nixpkgs.nixlore.dev>
In-Reply-To: <518886@nixpkgs.nixlore.dev>
References: <518886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518886#issuecomment-4418203454
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, if `gnuradio` is listed after `gnuradio.pythonEnv`, the shell provides the unwrapped version of `gnuradio-companion`, causing gobject-instrospection to fail.

Right.. Because `python.withPackages` creates a derivation with propagated build inputs, which include `gnuradio-companion` executable (part of the gnuradio package which provides many Python libraries). This is not because we use `unwrapped.python.withPackages` --- with `self.python.withPackages` or what ever you'd get the same result.

It is a tricky question. I'm not sure how to solve it without changing substantially the wrapping method in a way I wish it not to change.

BTW I encountered a very similar issue here:

- https://github.com/NixOS/nixpkgs/pull/463389
