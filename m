From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 2.10.1 -> 2.14.2
Date: Fri, 31 Jul 2026 08:11:25 +0000
Message-ID: <547458.r4826656526@nixpkgs.nixlore.dev>
In-Reply-To: <547458@nixpkgs.nixlore.dev>
References: <547458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547458#pullrequestreview-4826656526
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank a lot for the fixes @barrelful, I have two short points:

1. `patchJpdfium` has no code comment, required by nixpkgs convention: pkgs/README.md mandates documenting special packaging choices in the expression, and this is the single most unusual hack in the PR (binary surgery on a Maven jar). Every other hack in the file is commented; this one isn't. I suggest adding above the `patchJpdfium` let-binding:
```jpdfium 1.0.2's bundled x86_64 libicudata.so.74 carries an erroneous RWE PT_GNU_STACK, which makes the native library fail to load (upstream: Stirling-Tools/Stirling-PDF#6869). Fixed upstream by Stirling-Tools/JPDFium#19, shipping with the next natives publish. Remove this workaround when Stirling-PDF bumps jpdfium past 1.0.2.```
 
2. aarch64-linux gap. `patchJpdfium` is gated to `isLinux && isx86_64`, but `jpdfium-natives-linux-arm64:1.0.2` predates the same upstream fix and very likely has the same RWE stack — a runtime regression vs 2.10.1 (which had no jpdfium at all) on aarch64-linux, which `meta.platforms` includes. Before merge, someone should fetch that one jar and run scanelf -e on its libicudata. If RWE: either generalize the patch to both arches, or mark the package broken on aarch64-linux with a comment. (I could not verify the arm64 binary from here — flagging it is the honest answer.)
