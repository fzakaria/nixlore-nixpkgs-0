From: "Kha" <Kha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: use bundled clang and ld.lld
Date: Tue, 02 Dec 2025 09:21:58 +0000
Message-ID: <457058.c3601037796@nixpkgs.nixlore.dev>
In-Reply-To: <457058@nixpkgs.nixlore.dev>
References: <457058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457058#issuecomment-3601037796
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain what the patched Clang and LLD do differently to upstream – is there any way we could use the Nixpkgs LLVM packaging instead?

Our LLVM is compiled with some custom flags but I think the larger issue is that the LLVM API is not stable. So as elan needs to work with arbitrary Lean versions using arbitrary LLVM versions, including future ones ideally, it wouldn't be clear to me how to do such a substitution in a robust way.
