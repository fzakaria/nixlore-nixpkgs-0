From: "ISibboI" <ISibboI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: support old CPUs for 2.4.0+
Date: Tue, 31 Mar 2026 10:01:14 +0000
Message-ID: <504426.c4161425942@nixpkgs.nixlore.dev>
In-Reply-To: <504426@nixpkgs.nixlore.dev>
References: <504426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504426#issuecomment-4161425942
X-GitHub-Login: ISibboI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar take a look at the latest documentation of the environment variable here: https://github.com/numpy/numpy/pull/30305/changes

>Attempting to disable baseline features will lead to ``ImportError``. When the
>requested feature was not included in ``cpu-dispatch`` a warning is emitted
>and the entry is ignored. Features that are unavailable on the current CPU
>are simply skipped.

`NPY_DISABLE_CPU_FEATURES` only concerns dispatch at runtime. It cannot make numpy choose code paths that have not been compiled in. Hence, if numpy is compiled only with support for CPUs that require e.g. `X86_V2`, then setting an environment variable will not allow it to run on CPUs that don't have `X86_V2`.
