From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semgrep: fix `semgrep-core` patchelf and pin mcp
Date: Fri, 30 Oct 2026 21:13:14 +0000
Message-ID: <580821.c6533578408@nixpkgs.nixlore.dev>
In-Reply-To: <580821@nixpkgs.nixlore.dev>
References: <580821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580821#issuecomment-6533578408
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the current PR head (`9c1bee2`) on x86_64-linux, and the workaround builds successfully.

I also tested the upstream fix from [NixOS/patchelf#672](https://github.com/NixOS/patchelf/pull/672). Restoring the original semgrep-core recipe, with a single Patchelf invocation and the original longer RPATH, reproduces the assertion with unpatched Patchelf 0.19.2. Applying only #672's source changes fixes the build without adding the glibc symlinks.

The resulting Semgrep package also passes its Nixpkgs-enabled tests and local Python/JavaScript scan checks. I retained the independent mcp_1 change for this comparison.

I think using the upstream Patchelf fix is the cleaner solution to the ELF issue than adding this package-specific workaround.
