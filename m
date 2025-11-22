From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 18:40:55 +0000
Message-ID: <463804.c3566958100@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566958100
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue with sage patch is that it does not solve the problems globally, because I used this kind of pointer address computations several times in several files and there is a risk to make an error doing this kind of patches, and the risk is higher if this must be done at several locations. [] on vectors was not supposed to check anything, in order to have the fastest possible code. We have .at() for checks, why change? This is even more true for &vector_variable[], it should be translated to basic pointer arithmetic, no check! Fortunately the libstdc++ that comes with g++ allows disabling newly introduced checks with -U GLIBCXX_ASSERTIONS. Perhaps clang has something similar? Otherwise they are just breaking existing code.

In principle I agree, and I doubt any C++ compiler would break `&buffer[sz]` when buffer is a C array and `sz` is the buffer size, even if the C++ spec (unlike the C spec) allows them to do so.  However, in the vector case, `&buffer[C]` usually translates into `&(*(buffer.begin() + C))`. From that point on, there's a lot of iterator magic, and the compiler would need to inline not only `vector::operator[]`, but also a bunch of `vector::iterator` operators before it reduces to the array case. 

In the general case, `operator&`, `operator[]` and `operator*` can all be overloaded (and need not satisfy any laws), so the compiler really needs to inline everything down to the underlying array to cancel out the `&` and `*` in a sound manner. 

Edit: In hindsight, this message is just denial on my part. The compiler clearly would be smart enough to optimise `&buffer[sz]` to valid pointer arithmetic if the assert didn't exist. Indeed, any compiler that generated `std::vector` assembly less efficient than the array case would be a pretty bad one. A tradeoff between the benefit of doing bounds checks versus breaking this common programming idiom was made by the standard library implementers here. And it's a pretty unfortunate tradeoff.

Edit2: Ah, it wasn't the `libc++` people, it was the Nixpkgs core team. Ok, fine, since we can disable it on a per-package basis.
