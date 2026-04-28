From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: Fix signing on Darwin
Date: Tue, 28 Apr 2026 21:13:59 +0000
Message-ID: <507139.c4339103958@nixpkgs.nixlore.dev>
In-Reply-To: <507139@nixpkgs.nixlore.dev>
References: <507139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507139#issuecomment-4339103958
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, now it works? What changed? Is darwin.sigtool no longer in your path somehow?

I never tested 2ff9c783ebda94cbcb09defcce64a222deb725cd because it had been superceeded by b0f6f5961419c9337989296b2df8d73577876353 …  Perhaps it was a rebased dependency that broke it.   I’m not enough of a wizard to be able to tell what changed how the derivation was evaluated to know what caused the failure.

In summary:
- 2ff9c783ebda94cbcb09defcce64a222deb725cd - WFM
- b0f6f5961419c9337989296b2df8d73577876353 - InstallPhase fails w/ `libc++abi: terminating due to uncaught exception of type std::runtime_error: opening input file: No such file or directory`
- b6295243a52e8ede13cbed72a28ddaaf3cb58776 - InstallPhase also fails `No such file or directory` (but message is not prefixed with `libc++abi`)
