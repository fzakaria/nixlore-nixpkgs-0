From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 21:40:44 +0000
Message-ID: <514876.c4413733530@nixpkgs.nixlore.dev>
In-Reply-To: <514876@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#issuecomment-4413733530
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe switching from Autotools to CMake would speed up the build? I'm not sure what is recommended by upstream. (Also I don't see the analogue of `--enable-documentation=download` for the CMake build.)
> 
> Regading `CMake`, I don't think there is an official recommendation, but it does seem like people encounter more issues with the `CMake` build.  Maybe this is just because `CMake` is the more nuanced build system, but I thought `autotools` would be easier (and maybe more reproducible).  Looking into it, I also don't see the equivalent switch for downloading the documentation, and I think the documentation takes long enough to generate locally that it would offset the parallel speedup (~2 hrs on my laptop).  I make no claim to be an expert in either build system, but `autotools` seem(s/ed) easier.  It sounds like you know how to make `CMake` work, so maybe you can say: Does the `CMake` parallel build speed up the documentation builds by enough to make it worth it?

From my experience the CMake build would indeed be slightly more annoying to maintain. (And I guess the addition of `--enable-documentation=download` just on the autotools side indicates some preference for it, if only by @\d-torrance.)

While building Macaulay2 proper does speed up a bunch with CMake+Ninja, as expected, having to build the documentation from source makes the whole ordeal take considerably longer. (And I think CMake doesn't necessarily win over autotools in terms of building the docs from source faster, this part of the build does seem to parallelize when using autotools.)

I'd say keeping autotools is sensible.
