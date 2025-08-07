From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] scikit-build-core: Add setup hook to handle cmake flags
Date: Thu, 07 Aug 2025 18:28:26 +0000
Message-ID: <431701.c3165304607@nixpkgs.nixlore.dev>
In-Reply-To: <431701@nixpkgs.nixlore.dev>
References: <431701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431701#issuecomment-3165304607
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does this mean that env.SKBUILD_CMAKE_ARGS now silently has no effect?
> 
> At the moment yes. I also think that combining that with `cmakeFlags` would be confusing - why give 2 ways to do the same thing?
> 
> > (and potentially other ways of setting these)
> 
> You mean other ways to set cmake flags? as in the old ways that were modified in this PR? I'm not sure TBH how scikit-build-core behaves when both `SKBUILD_CMAKE_ARGS` and pypa build flags are used - [upstream's relevant docs](https://scikit-build-core.readthedocs.io/en/latest/configuration/index.html#configuring-cmake-arguments-and-defines) don't answer this question so it seems.
> 
> I agree that it'd be nice to document somehow your concern. I was thinking about documenting this new behavior anyway, but I wasn't sure if this is a good spot:
> 
> https://github.com/NixOS/nixpkgs/blob/866e911f1006e3f6da6a9bc30885633a56b70d6e/doc/languages-frameworks/python.section.md?plain=1#L530
> 
> Then I noticed no other Python build-system packages with such hooks document the behavior of their own hooks, so I thought I'd let it go. Please let me know if you have an idea where to write about it in `doc/languages-frameworks/python.section.md`.

If it's possible, maybe appending to SKBUILD_CMAKE_ARGS instead of overwriting would be simplest? There are still two ways of doing things but this seems less mysterious than silently ignoring this variable, I think.
