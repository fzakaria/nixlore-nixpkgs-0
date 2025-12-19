From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c0: fix compilation on Linux
Date: Fri, 19 Dec 2025 07:55:02 +0000
Message-ID: <456140.c3673982980@nixpkgs.nixlore.dev>
In-Reply-To: <456140@nixpkgs.nixlore.dev>
References: <456140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456140#issuecomment-3673982980
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the previous log of failing job on `aarch64-darwin` and it seemed to be not this package but one of its dependencies `mlton` failing tests. The failing tests turns out to be disabled in #471128, so I think this package should be good for now.

When playing with the failure locally, I realized a bigger problem of the `patchShebangs` usage that some scripts that needs to be patched on build time also turns out to be placed into output directory. So I did some digging and found out there is a somewhat undocumented option `patchShebangs --update` that looks to fit exactly this job (#238525).

However as I tried to add `patchShebangs --update` to the `postInstall` section, it does show up log message of `patching script interpreter paths in ...` but the shebangs in the scripts are not patched at all. I also tried `patchShebangs --host` with no success. But `patchShebangs --build` works though is semantically incorrect. Any ideas on how to fix this?

BTW, this package seems to be running some built executables during the build process so cross-compilation is unlikely to work at all even if this is fixed.
