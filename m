From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC]python-venv: append system python's home when activating python venv
Date: Wed, 05 Nov 2025 11:13:50 +0000
Message-ID: <458510.c3490611868@nixpkgs.nixlore.dev>
In-Reply-To: <458510@nixpkgs.nixlore.dev>
References: <458510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458510#issuecomment-3490611868
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that it's pretty clear from my comments, that I am mostly against this idea (not that I am an authority on this or have any kind of veto power 😅).

In particular, I am not convinced by the "this is an enhancement that has no conflict for other platforms" argument. Both because I am not sure that this is a unilateral improvement (I have outlined some of the UX gotchas that your proposed solution would bring in my previous comment) and I'm not even sure what you mean by "other platforms" here (it seems to me that this would affect NixOS, non-NixOS and darwin, what other platforms are there?).

Your suggestion does improve this **one particular** use case, but I feel that mixing ephemeral `nix-shell`s with python `venv`s and `--system-site-packages` is already quite an advanced "I know what I am doing" kind of use case. IMHO, most users of this `nix-shell` + `venv` + `--system-site-packages` combination should already be experienced enough to understand that the `pytest` binary is supposed to be added to `PATH` by `nix-shell` and therefore simply activating the `venv` outside of the ephemeral `nix-shell` environment would not "automagically" make the `pytest` binary available.

Finally, even if this **was** actually an unambiguous enhancement, I am still not sure if NixOS/nixpkgs would be the right place for it. You mentioned upstreaming this to CPython / pypy. I think that it might make more sense to post a more nixpkgs-agnostic version of your proposal as an RFC in the [Ideas category on the official Python Discuss](https://discuss.python.org/c/ideas/6).
