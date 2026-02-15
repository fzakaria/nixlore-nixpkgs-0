From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: move environment variables into env for structuredAttrs
Date: Sun, 15 Feb 2026 10:05:01 +0000
Message-ID: <489960.c3904111738@nixpkgs.nixlore.dev>
In-Reply-To: <489960@nixpkgs.nixlore.dev>
References: <489960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489960#issuecomment-3904111738
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to be caused by lix at all. `pkgsStatic.aws-sdk-cpp.tests` or `pkgsStatic.arrow-cpp` runs into the same eval failure.

`__structuredAttrs = true;` would be fine, although I wonder why this only happens with the `makeStaticBinaries` adapter when it evaluates `(args ? env.NIX_CFLAGS_LINK)`.
