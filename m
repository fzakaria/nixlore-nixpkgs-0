From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monotone: migrate to by-name, use finalAttrs
Date: Mon, 08 Jun 2026 16:26:44 +0000
Message-ID: <529588.c4651104546@nixpkgs.nixlore.dev>
In-Reply-To: <529588@nixpkgs.nixlore.dev>
References: <529588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529588#issuecomment-4651104546
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529588`
Commit: [`b1bfb979713fbbc5dbd88eb684488e8871e4e428`](https://github.com/NixOS/nixpkgs/commit/b1bfb979713fbbc5dbd88eb684488e8871e4e428) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1bfb979713fbbc5dbd88eb684488e8871e4e428..pull/529588/head))
Merge: [`60e0bf5c8c2d9d297a175e8e0056f078c6e1423c`](https://github.com/NixOS/nixpkgs/commit/60e0bf5c8c2d9d297a175e8e0056f078c6e1423c)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/27151152341

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ikiwiki-full
- monotone

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ikiwiki-full
- monotone

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- monotone

---

monotone
<pre>   45 |         *__last = _IterOps&lt;_AlgPolicy&gt;::__iter_move(__ptr);
      |                 ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__algorithm/push_heap.h:62:8: note: in instantiation of function template specialization &#x27;std::__sift_up&lt;std::_ClassicAlgPolicy, rev_cmp &amp;, std::__wrap_iter&lt;std::pair&lt;rev_height, revision&lt;id&gt;&gt; *&gt;&gt;&#x27; requested here
   62 |   std::__sift_up&lt;_AlgPolicy, __comp_ref_type&lt;_Compare&gt; &gt;(std::move(__first), std::move(__last), __comp, __len);
      |        ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/__algorithm/push_heap.h:71:8: note: in instantiation of function template specialization &#x27;std::__push_heap&lt;std::_ClassicAlgPolicy, std::__wrap_iter&lt;std::pair&lt;rev_height, revision&lt;id&gt;&gt; *&gt;, rev_cmp&gt;&#x27; requested here
   71 |   std::__push_heap&lt;_ClassicAlgPolicy&gt;(std::move(__first), std::move(__last), __comp);
      |        ^
/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include/c++/v1/queue:928:8: note: in instantiation of function template specialization &#x27;std::push_heap&lt;std::__wrap_iter&lt;std::pair&lt;rev_height, revision&lt;id&gt;&gt; *&gt;, rev_cmp&gt;&#x27; requested here
  928 |   std::push_heap(c.begin(), c.end(), comp);
      |        ^
src/cmd_diff_log.cc:848:18: note: in instantiation of member function &#x27;std::priority_queue&lt;std::pair&lt;rev_height, revision&lt;id&gt;&gt;, std::vector&lt;std::pair&lt;rev_height, revision&lt;id&gt;&gt;&gt;, rev_cmp&gt;::push&#x27; requested here
  848 |         frontier.push(make_pair(db.get_rev_height(*i), *i));
      |                  ^
3 warnings and 2 errors generated.
make[2]: *** [Makefile:2528: src/cmd_diff_log.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-5968-3431907908/source&#x27;
make[1]: *** [Makefile:2644: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-5968-3431907908/source&#x27;
make: *** [Makefile:1476: all] Error 2</pre>
