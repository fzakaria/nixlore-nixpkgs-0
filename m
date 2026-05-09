From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Sat, 09 May 2026 02:29:30 +0000
Message-ID: <514876.r4248046695@nixpkgs.nixlore.dev>
In-Reply-To: <514876@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#pullrequestreview-4248046695
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That took a while! I made a lot of comments. I think the most important are:

- `ForeignFunctions.m2` is fine I don't think we need to drop it.
- `buildInputs` / `nativeBuildInputs` should be cleaned up.
- We should include the more extensive tests under `passthru.tests` so they are easily accessible but don't block builds.
- `enableParallelBuilding = true;` does nothing on my end :(

Other questions / possible changes:
- It might be good to add an `updateScript` under `passthru`, I think I know how to deal with updating the hash for the docs tarball.
- Maybe switching from Autotools to CMake would speed up the build? I'm not sure what is recommended by upstream. (Also I don't see the analogue of `--enable-documentation=download` for the CMake build.)
