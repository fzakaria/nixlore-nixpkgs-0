From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispc: unbreak on darwin
Date: Thu, 06 Nov 2025 01:52:10 +0000
Message-ID: <458797.c3494443134@nixpkgs.nixlore.dev>
In-Reply-To: <458797@nixpkgs.nixlore.dev>
References: <458797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458797#issuecomment-3494443134
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suspect that #407738, which changed the default LLVM from 19 to 21, might be the cause.

**Update**: I can now confirm it's related — the build works fine with LLVM 19 without any patches. I suspect this is due to an LLVM version mismatch: the build uses libcxx 19 (from darwin stdenv), while LLVM 21 is provided as a runtime dependency.
