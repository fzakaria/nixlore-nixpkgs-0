From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.clang-tools: use bash for wrapper
Date: Thu, 17 Sep 2026 00:47:55 +0000
Message-ID: <563394.c5706711463@nixpkgs.nixlore.dev>
In-Reply-To: <563394@nixpkgs.nixlore.dev>
References: <563394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563394#issuecomment-5706711463
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the series, and thanks for the split of the patches.

But I think we need to fix the following:

- the title of the PR currently says it's _fix[ing] wrapper bash-isms_ but instead what is happening is it now _runs wrapper with bash [to accommodate for bash-isms]_;
- the commit message of the first patch in the series - and the PR description - no longer seems to reflect what it actually does. One could read its commit message as if the problem to solve is that the script is running with bash. ("_Even if /bin/sh is bash, it will run in POSIX-compatible mode..._") Wherein the real issue is that the script is **NOT** running with bash. I'd suggest to change the wording to better explain the failure.

Otherwise, the code looks fine. (Thanks for the regression test!)

---

@SFrijters this makes me think that the way `strictDeps` are adopted introduces impurities into previously pure packages: before `strictDeps`, `bash` was always in `HOST_PATH` and all scripts with `/bin/sh` shebang were patched to point to in-store `sh` (from `bash`). Now, unless they explicitly opt into one of shells as `buildInputs`, these scripts are (silently) left with a shebang pointing to `/bin/sh` - which is kinda standard (POSIX) but not really (as we can see even in this PR where bash "POSIX" mode is not really POSIX). I'd rather have those scripts point to in-store. Perhaps `stdenv` should warn or - better? - fail if a script shebang points outside the store? (Do we need `strictShebangs = true`?)
