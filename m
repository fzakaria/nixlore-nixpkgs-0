From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 16:07:38 +0000
Message-ID: <463804.c3566838078@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566838078
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, the issue @Feyorsh described above was also reported as https://github.com/sagemath/giac/issues/1. At first, I thought @orlitzky's patch in the Sage issue was just fixing an overzealous assertion enabled by `_GLIBCXX_ASSERTIONS`. However, although `&array[size]` is valid C99, it seems like it might really be undefined behavior in C++, which sort of makes sense due to operator overloading issues. See the discussions at https://stackoverflow.com/questions/988158/take-the-address-of-a-one-past-the-end-array-element-via-subscript-legal-by-the and https://cplusplus.github.io/CWG/issues/232.html for more details on the C++ confusion. I now believe @Feyorsh and @orlitzky are right to claim &buffer[C] is not guaranteed to be safe in C++ (unlike in C99).

(The above paragraph was rewritten to reflect my new understanding of the situation.)

Let's wait until @Feyorsh tries my patch and @orlitzky's linked patch. It's very likely that there are two different issues: (1) the issue I'm seeing on Valgrind, and (2) the fact that taking the address of one past the end of the array is fine in C, but probably not fine in C++.
