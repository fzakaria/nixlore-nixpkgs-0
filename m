From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: don't strip upstream binaries on darwin
Date: Wed, 08 Jul 2026 03:54:58 +0000
Message-ID: <528893.c4911223346@nixpkgs.nixlore.dev>
In-Reply-To: <528893@nixpkgs.nixlore.dev>
References: <528893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528893#issuecomment-4911223346
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Open question: should this also apply to the Linux package, since Discord is also an upstream pre-built binary there as well, or is it better to keep this Darwin-only since the corruption was only reproduced with Darwin’s llvm-strip?

Strictly speaking, the bug would also affect Linux LLVM stdenv. Not sure if it's a real scenario, but if you want to be pedantic, you could guard this workaround with `isClang` check.
