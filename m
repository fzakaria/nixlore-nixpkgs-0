From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: Init at 2.0.1/HEAD
Date: Wed, 15 Oct 2025 20:46:33 +0000
Message-ID: <447819.c3408215301@nixpkgs.nixlore.dev>
In-Reply-To: <447819@nixpkgs.nixlore.dev>
References: <447819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447819#issuecomment-3408215301
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Perhaps we could merge the two together? I note yours doesn't install `udev` rules, or have distinct `propagatedBuildInputs`/`buildInputs`, which may affect `mtkclient`.
> 
> I'll pull in the udev stuff, although `50-android.rules` is going to be obsolete once systemd 258 lands (which might very well be before `mtkclient` gets merged given the existing timeline).

It might be different to upstream `50-android.rules`, it's worth running a `diff` between the two to verify.

> As for the `propagatedBuildInputs` stuff, that sounds kind of excessive. Is there anything that actually breaks if all the Python dependencies are not propagated?

Some dependencies are runtime dependencies, so probably best to check all the commands `mtkclient` exposes (I'll check your PR, see if it exposes all binaries as defined in `pyproject`) don't require X, Y dependency.
