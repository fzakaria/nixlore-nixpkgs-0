From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 19:40:30 +0000
Message-ID: <440273.c3263997048@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#issuecomment-3263997048
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now includes the temporary `meta.broken` for the LLVM backend of GHC, as discussed with Haskell maintainers in the relevant PRs, but should not change or regress any Haskell builds that are part of the release jobset. I have added `meta.broken` to `opencl-clang`/`intel-graphics-compiler` here as well, to check eval and as a fallback option given the uncertainty around https://github.com/NixOS/nixpkgs/pull/440272; my patch in https://github.com/NixOS/nixpkgs/pull/440534#pullrequestreview-3193917992 seems like the most viable way to keep the package working if we don’t proceed with the drop. Everything else has been fully dealt with already.

@athas I see you commented on https://github.com/jrprice/Oclgrind/issues/209; do you think there’s a realistic chance of it getting updated upstream to support recent LLVM any time soon (preferably LLVM 19 or higher, as there’s a decent chance we’ll drop 18 in 26.05)? If so, I’m happy to mark it as `broken` rather than dropping for now – I saw there had been no commits for three years, so I wasn’t too hopeful about the prospect of continued upstream maintenance. If not, an out‐of-tree package as described in https://github.com/jrprice/Oclgrind/issues/209#issuecomment-3263684989 seems like a good solution to me.

@wolfgangwalther I do not understand the listed rebuilds for `haskellPackages.GlomeVec` and `haskellPackages.spaceprobe`. Any insights?

@philiptaron @alyssais @sternenseemann I believe I have addressed all of your review comments that I haven’t explicitly responded to saying otherwise; would be great if you can double‐check my work and mark threads resolved as appropriate :)
