From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.lightgbm: fix builds
Date: Wed, 08 Apr 2026 18:23:11 +0000
Message-ID: <507972.c4208519036@nixpkgs.nixlore.dev>
In-Reply-To: <507972@nixpkgs.nixlore.dev>
References: <507972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507972#issuecomment-4208519036
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To make this abundantly clear: the stdenv suggestion does and and could not replace the std=... flag. I assume Gaetan attached it to the hunk by accident. Also, from BCC
> […](#)
> We also wouldn't put std=... in the cuda [setup] hooks because we don't know which value, generally, to use, and because upstream projects often configure their own On 8 April 2026 17:48:11 UTC, Someone ***@***.***> wrote: @SomeoneSerge commented on this pull request. > @@ -82,6 +82,9 @@ buildPythonPackage rec { cudaPackages.cuda_cudart ]; + # build fails otherwise + env.NVCC_APPEND_FLAGS = lib.optionalString cudaSupport "-std=c++14"; > the cuda stdenv doesn't fix having to tell nvcc to use stdc++14. 👍🏿 > The effectiveStdenv hack seems to deal with picking up the correct libstdc++ and such, for example xgboost only wants to have this until this becomes unnecessary. For picking up the right `(cc, libstdc++)`, and `override { stdenv = backendStdenv; }` is for preventing the other stdenv and its cc from leaking into the build. The latter is somewhat optional, but the leakage can result in, on one hand, in mixing object files from different cc releases ("works in practice but nobody offers guarantees"), and on the other in the hypothetical possibility that cuda tools use up wrong cc. If lightgbm builds cuda kernel, it "should" conditionally override stdenv, so far s we don't have a better system to configure this transparently to individual packages...

Originally, I hoped it could help with the build failure, but it turned out to be indeed unrelated.
