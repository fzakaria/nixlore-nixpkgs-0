From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.buildEnv: fix venv creation
Date: Fri, 12 Sep 2025 21:18:14 +0000
Message-ID: <442206.c3286844600@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206#issuecomment-3286844600
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I quit this approch mainly for the concern of possible binaries executable that really need the python-env's interpreter while we can't patch them. I think we do need the NIX_PYTHONPATH.

Hmmm. I wonder, are binary executables that 1) ship as part of a python package and 2) call into python themselves even a thing? I can't think of a single example right now. I think that for python packages, in 90% of cases, `bin` only contains python scripts and among the remaining 9.9% are binaries/shell scripts that just run without calling into python (and they are instead themselves invoked **from** python or are just supplementary helper programs, e.g. for generating shell completions).

But if you think that binaries that call into python are common, then it's true that they might end up with a hard-coded path to the non-env version of the python binary. Although, it would be really helpful if you could come up with an example of such a binary (for testing).
