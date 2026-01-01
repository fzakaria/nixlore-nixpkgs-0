From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2025 -> 2025-1
Date: Thu, 01 Jan 2026 09:56:53 +0000
Message-ID: <474227.c3703489401@nixpkgs.nixlore.dev>
In-Reply-To: <474227@nixpkgs.nixlore.dev>
References: <474227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474227#issuecomment-3703489401
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the recent merge of staging, `gcc15` being the new standard compiler causes the source overridden version of vampire that isabelle uses to fail to build. Even patching the obvious missing `#include <cstdint>` error gives this lovely beast:
```
In file included from /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/hashtable.h:37,
                 from /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/unordered_map.h:33,
                 from /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/unordered_map:43,
                 from ./Lib/STL.hpp:19,
                 from ./Shell/Options.hpp:55,
                 from ./Kernel/MismatchHandler.hpp:20,
                 from ./Indexing/Index.hpp:26,
                 from ./Indexing/LiteralIndex.hpp:21,
                 from ./Inferences/Induction.hpp:24,
                 from Indexing/InductionFormulaIndex.cpp:17:
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/hashtable_policy.h: In instantiation of 'constexpr std::__detail::_Hashtable_alloc<_No>
./Inferences/Induction.hpp:66:17:   recursively required from 'std::unordered_map<_Key, _Tp, _Hash, _Pred, _Alloc>::unordered_map() [with _Key = Kernel::Clause*; _Tp>
   66 |     : _indTerm(t) {}
      |                 ^
./Inferences/Induction.hpp:66:17:   required from here
/nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/hashtable_policy.h:1475:67: error: converting to 'Lib::STLAllocator<std::__detail::_Ha>
 1475 |       [[__no_unique_address__]] _Hashtable_ebo_helper<_NodeAlloc> _M_alloc{};
      |                                                                   ^~~~~~~~
In file included from ./Lib/VString.hpp:26,
                 from ./Forwards.hpp:18,
                 from Indexing/InductionFormulaIndex.hpp:19,
                 from Indexing/InductionFormulaIndex.cpp:15:
./Lib/STLAllocator.hpp:51:21: note: 'Lib::STLAllocator<T>::STLAllocator() [with T = std::__detail::_Hash_node<std::pair<Kernel::Clause* const, Lib::Stack<Kernel::Lit>
   51 |     inline explicit STLAllocator() {}
      |                     ^~~~~~~~~~~~
 ```
I've spent the day refactoring the current vampire build to be up to date, but none of those changes fix the above problem, which by my guess was fixed in upstream by the removal of the internal `VString` library they use, but I'm not certain. Regardless, without updating the version of vampire that isabelle uses, the best way I can see to move the old vampire mkDerivation into isabelle and change to use the `gcc14Stdenv`, as seen at [fix-isabelle-vampire](https://github.com/sempiternal-aurora/nixpkgs/commit/3af0e002ee04f8ad5f9030733955c3ee07370591). Let me know your thoughts!

edit: Explicitly say to use gcc14Stdenv
