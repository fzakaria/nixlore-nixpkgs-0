From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Mon, 06 Oct 2025 16:07:39 +0000
Message-ID: <431477.c3372520091@nixpkgs.nixlore.dev>
In-Reply-To: <431477@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#issuecomment-3372520091
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does `linuxHeaders` depend on the host platform's rsync

There is a bit more nuance required here.
First of, our platform triple:
- host: the platform for which we compile a specific package (e.g. `rsync`)
- build: the platform on which we do builds
- target: the platfrom which to target with the final package that we queued

Now, if you want an android `hello`, you first need a compiler that can run on the build platform, e.g. clang. Building that compiler is a *native* build, only after the compiler the cross-platform builds start. This means, even if you want to build android `hello`, you need a linux `clang`. And as it happens, `compiler-rt` (which will be executed on linux) happens to require `linuxHeaders` (which is normal, this is just a native build).

While on the way to `clang`, both host and build are linux (denoting that part of the build is native), but the target will be android (because thats the ultimate goal). This differentiation is needed, because compilers need to be built with different features depending on the platform they are supposed to compile for.

The infinite recursion happens, because `availableOn` does weird things (e.g. looking through derivation outputs). It happens to somehow not be a problem on fully native builds, but `linuxHeaders` being pulled is not wrong.
