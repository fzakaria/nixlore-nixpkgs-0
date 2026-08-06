From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sword: fix cross-compile
Date: Thu, 06 Aug 2026 03:14:47 +0000
Message-ID: <549735.c5199969944@nixpkgs.nixlore.dev>
In-Reply-To: <549735@nixpkgs.nixlore.dev>
References: <549735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549735#issuecomment-5199969944
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some change that unblocks curl on Windows should bubble up to the main curlMinimal package. Having it broken on Windows breaks a LOT of other things in the cross compile target. But the dependency there is a bit more invasive because it would trigger a rebuild for most `pkgsCross` targets that are Windows but not Cygwin.

The core problem is that Bash is unsupported and there is no intention to support it on Windows because of how tightly it integrates POSIX calls into its structure. The decision has already been handed down to not even try to support building Bash on Windows. This makes curl unavailable on Windows because of its newly introduced dependency on Bash to support the one wrapper shell script, which is unnecessary to anyone just wanting the library.
