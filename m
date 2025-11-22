From: "parisseb" <parisseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 17:10:40 +0000
Message-ID: <463804.c3566896874@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566896874
X-GitHub-Login: parisseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with sage patch is that it does not solve the problems globally, because I used this kind of pointer address computations several times in several files and there is a risk to make an error doing this kind of patches, and the risk is higher if this must be done at several locations.
[] on vectors was not supposed to check anything, in order to have the fastest possible code. We have .at() for checks, why change? This is even more true for &vector_variable[], it should be translated to basic pointer arithmetic, no check!
Fortunately the libstdc++ that comes with g++ allows disabling newly introduced checks with -U GLIBCXX_ASSERTIONS. 
Perhaps clang has something similar? Otherwise they are just breaking existing code.
