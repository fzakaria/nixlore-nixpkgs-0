From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.sqlite
Date: Fri, 11 Sep 2026 20:50:10 +0000
Message-ID: <495182.c5640471464@nixpkgs.nixlore.dev>
In-Reply-To: <495182@nixpkgs.nixlore.dev>
References: <495182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495182#issuecomment-5640471464
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On bd9326274b99a087d554057e76312fe93be8bfbb (master 2026-09-10) I can build `pkgsLLVM.sqlite`.

The failures reapear when I revert 97ab3112c6a821a3a5c48d1739c91582c87520cc, so I assume it "fixed" the sqlite build.

I think the commit effectively just disabled the failing tcl tests, while not fixing the root cause (broken unwinding triggered in pthread_exit), but that probably belongs in a seperate issue/PR.

Note: The "Simple Reproducer" from above can still be used to provoke the unwind issue.
