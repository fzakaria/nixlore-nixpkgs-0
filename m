From: "gammieduncan" <gammieduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Fri, 19 Sep 2025 18:08:25 +0000
Message-ID: <442479.c3313253397@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3313253397
X-GitHub-Login: gammieduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But then the problem happens in callers that bypass this builder and invoke cmake $cmakeFlags unquoted (some external packages do this, like I saw it in pkgs/top-level/emscripten-packages.nix): raw ; in list-valued -D…= splits the shell command.
> 
> Ah! I don't think[1](#user-content-fn-1-d7eef65fc4c3671d9f50a0f3fbd13aaa) expansions or semicolons inside unquoted `$cmakeFlags` there are interpreted, but this immediately reminds me that there's a few places in `python-packages/` where we (or at least I) abuse `os.environ.get("cmakeFlags", "").split()` in `setup.py` and the like. Notably, this abuse won't work with `cmakeFlagsArray`... This `split()` only "interprets" whitespaces, not semicolons, so it's implicitly "ok" for `cmakeFlags`, but it's far from obvious
> 
> Leads to two conclusions:
> 
> 1. Work required to make python-packages and the like support `*Array` variables which are not exported in the environment.
> 2. We should rather fix those "abusive callers" than avoid passing them the inputs by moving them to `*Array` variables?
> 
> ## Footnotes
> 1. ```
>      ❯ flags="; echo foo"
>      ❯ echo $flags
>      ; echo foo
>    ```
>    
>    
>    [↩](#user-content-fnref-1-d7eef65fc4c3671d9f50a0f3fbd13aaa)

Thanks, unless you think this should be separated into a separate PR/issue, I just pushed a targeted sweep to address the abusive callers (still keeping back-compat):

* Python hook: export CMAKE_FLAGS_NL (newline-delimited args) when cmakeFlagsArray is present (pkgs/development/interpreters/python/setup-hook.sh).
* python-packages: stop doing .split() on cmakeFlags; prefer CMAKE_FLAGS_NL, fall back to shlex.split(os.environ["cmakeFlags"]). Updated dm-tree and the vLLM patch (0002-setup.py-nix-support-respect cmakeFlags.patch) accordingly.
* Shell caller: fix pkgs/top-level/emscripten-packages.nix to pass CMake flags via a quoted array (concatTo …; emcmake cmake … "${flagsArray[@]}").

This should let existing cmakeFlags users to keep working, while also allowing list-valued -D… definitions to live safely in the array path. 

@ConnorBaker thanks for taking a look - had an onsite at work this week, otherwise would've gotten to this sooner. The scope of this issue has expanded a bit, happy to break it up if need be
