From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shader-slang: fix LLVM build
Date: Tue, 26 Aug 2025 13:51:48 +0000
Message-ID: <436961.c3224270443@nixpkgs.nixlore.dev>
In-Reply-To: <436961@nixpkgs.nixlore.dev>
References: <436961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436961#issuecomment-3224270443
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `shader-slang-llvm` which sets `withLLVM = true;` so this gets catched by nixpkgs-review and built by hydra in the future. However, I came to realize that the final binaries and libraries do not seem to link to LLVM anymore when `withLLVM = true;`. I'm _pretty_ sure this used to be different when I originally created this package, so we should try to figure out what's going on here before merging (to make LLVM support actually work).

In the shader-slang repository, only slang-test seems to explicitly link against slang-llvm. How is LLVM mode supposed to work? As libslang-llvm.so also does not seem to be loaded at runtime by libslang or slangc, only by slang-test.
