From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firefox -> onnxruntime
Date: Tue, 28 Jul 2026 10:24:44 +0000
Message-ID: <546608.c5102929406@nixpkgs.nixlore.dev>
In-Reply-To: <546608@nixpkgs.nixlore.dev>
References: <546608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546608#issuecomment-5102929406
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one fix was merged at https://github.com/NixOS/nixpkgs/issues/544701 . You'll probably need https://github.com/NixOS/nixpkgs/pull/546053 as well. I was able to compile it by disabling parallel builds via `  enableParallelBuilding = false;` (else the build runs out of memory even with 64GB, probably because I have > 12 cores) which took ~6 hours. I should probably just limit the parallelization to fewer cores instead but I dunno if NIX_BUILD_CORES is enough for that.
