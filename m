From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Mon, 17 Aug 2026 21:46:33 +0000
Message-ID: <539430.c5320640269@nixpkgs.nixlore.dev>
In-Reply-To: <539430@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-5320640269
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mildsunrise, would you be willing to review the revised patch, or point me to the appropriate LLVM reviewer? I noticed that you authored the shared `compiler-rt atomic-runtime` logic that this extends, and your DSO concern drove the stage-specific revision (thanks for pointing that out).

The final MinGW runtime now uses the shared atomic DLL; only `compiler-rt-no-libc` keeps atomics in `builtins.a`. The cross toolchain builds successfully, and the native Windows-on-ARM EXE/DLL stress test passed with both 8 and 16 threads (@greg-hellings had the good sense to overload it a bit). I believe the patch is ready for review.

Thanks in advance; this will fix an issue I ran into for a cross-platform product still under development, and a personal detest for x86_64 hegemony (...literally while typing this on NixOS-on-WSL-on-Windows-on-x86_64, sigh) pushed me into a Windows arm64 excursion. 😀

(side note: Did you all know that WSL uses 9P from Plan9 for its cross-OS filesystem layer?? I saw it in the process list and was like WHAT?)
