From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vt: init at unstable-c6bd159
Date: Mon, 02 Nov 2026 10:31:26 +0000
Message-ID: <581291.c6574917514@nixpkgs.nixlore.dev>
In-Reply-To: <581291@nixpkgs.nixlore.dev>
References: <581291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581291#issuecomment-6574917514
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the ping, @rollf. Since `vt` embeds htslib

The concern: `fetchSubmodules = true` bundles an htslib snapshot from April 2021 (before 1.12) into the binary. 

Upstream `vt` has not been updated since May 2021. This means every future security fix to htslib in nixpkgs will not reach this copy of `vt`, the embedded library will keep its old bugs forever, and htslib is the code that parses VCF/BCF/BAM files

The good news: `vt` does not actually need the bundled copy. 
I tested building it against `pkgs.htslib` and `pkgs.pcre2`, without submodules. It compiles, links to the shared libraries, and works (`view`, `peek`, `decompose`). 

The changes needed are small:
- remove `fetchSubmodules` and the `htscodecs/version.h` patch (no longer needed)
- add `htslib` and `pcre2` to `buildInputs`
- in the Makefile: `LIBHTS = -lhts`, `LIBPCRE2 = -lpcre2-8`, empty `LIBDEFLATE`, and remove the `-I./lib/...` flags for those two
- one new compiler flag: `-DPCRE2_CODE_UNIT_WIDTH=8` (modern pcre2 requires this; the old bundled header did not)

The other bundled directories (`Rmath`, `libsvm`, `tclap`) are fine to keep because they do numerical work and CLI parsing, not security-sensitive file parsing.

One concern: with system libraries, a future htslib API change *could* break the `vt` build. If that happens and nobody patches it, the package would need to be marked broken and removed 

What do you think about?
Could you rework the expression to use the system libraries? 
Would you like me to push the changes to your PR?
