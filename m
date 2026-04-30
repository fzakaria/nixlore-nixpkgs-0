From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Thu, 30 Apr 2026 21:55:56 +0000
Message-ID: <514323.c4356426526@nixpkgs.nixlore.dev>
In-Reply-To: <514323@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#issuecomment-4356426526
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force-pushed to refactor the clang-scan-deps wrapping.

The original implementation manually called `substituteAll` and created a `-unwrapped` symlink, reusing the clangd-specific `clang-tools/wrapper` script. It has been replaced with a dedicated `clang-scan-deps-wrapper.sh` using the existing `wrap` function, consistent with how other tools (e.g. `go-wrapper.sh`, `gnat-wrapper.sh`) are handled.
