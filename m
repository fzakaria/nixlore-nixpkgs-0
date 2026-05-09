From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 18:47:20 +0000
Message-ID: <514876.c4413407833@nixpkgs.nixlore.dev>
In-Reply-To: <514876@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#issuecomment-4413407833
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That took a while! I made a lot of comments. I think the most important are:
> 
>     * `ForeignFunctions.m2` is fine I don't think we need to drop it.
> 
>     * `buildInputs` / `nativeBuildInputs` should be cleaned up.
> 
>     * We should include the more extensive tests under `passthru.tests` so they are easily accessible but don't block builds.
> 
>     * `enableParallelBuilding = true;` does nothing on my end :(
> 
> 
> Other questions / possible changes:
> 
>     * It might be good to add an `updateScript` under `passthru`, I think I know how to deal with updating the hash for the docs tarball.
> 
>     * Maybe switching from Autotools to CMake would speed up the build? I'm not sure what is recommended by upstream. (Also I don't see the analogue of `--enable-documentation=download` for the CMake build.)

Regading `CMake`, I don't think there is an official recommendation, but it does seem like people encounter more issues with the `CMake` build.  Maybe this is just because `CMake` is the more nuanced build system, but I thought `autotools` would be easier (and maybe more reproducible).  Looking into it, I also don't see the equivalent switch for downloading the documentation, and I think the documentation takes long enough to generate locally that it would offset the parallel speedup (~2 hrs on my laptop).  I make no claim to be an expert in either build system, but `autotools` seem(s/ed) easier.  It sounds like you know how to make `CMake` work, so maybe you can say: Does the `CMake` parallel build speed up the documentation builds by enough to make it worth it?
