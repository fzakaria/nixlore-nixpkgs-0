From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: unstable-2025-11-14 -> 7.0.0
Date: Sat, 01 Aug 2026 18:36:11 +0000
Message-ID: <546860.c5152826379@nixpkgs.nixlore.dev>
In-Reply-To: <546860@nixpkgs.nixlore.dev>
References: <546860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546860#issuecomment-5152826379
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that'd make sense, yeah. Right now I have to manually `-a` them because `nixpkgs-review` can't check `rocm/cudaSupport = true` eval-diff very nicely. At the moment `onedpl` is the only consumer of `intel-llvm` fwiw.

Not sure though if it should be `tests = <...> // { inherit onedpl; }` and have the rocm/cuda variants go via `pkgsRocm/Cuda.intel-llvm.tests.onedpl` or to always have all of them? Afaict basically nowhere does a package import `pkgsRocm/Cuda`

Added the former variant for now (and slightly extended the update-script to handle a vendored dep)
