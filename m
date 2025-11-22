From: "parisseb" <parisseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 15:46:02 +0000
Message-ID: <463804.c3566820532@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566820532
X-GitHub-Login: parisseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the first patch is already done, perhaps you have an old source tree of giac? I didn't know about the second one, it's now done, thanks for pointing.

For the __clang__ defines, unless I'm mistaken, the patch was done because clang did not support C array of pointers of size known only at runtime. I don't understand why it would change something if they are allocated with malloc/free or alloca. If this fixes the issue with arm64 darwin, I'll replace __clang__ with __oldclang__ (since some ports of giac may still use old versions of clang).
