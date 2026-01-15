From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2025.10.13.00 -> 2026.01.05.00
Date: Thu, 15 Jan 2026 15:36:18 +0000
Message-ID: <477363.c3755453861@nixpkgs.nixlore.dev>
In-Reply-To: <477363@nixpkgs.nixlore.dev>
References: <477363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477363#issuecomment-3755453861
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477363`
Commit: `5b01f39453e378c987b625fdd61c83a6508df40c`

---
### `x86_64-linux`

  :x: 21 packages failed to build:

- buck
- edencommon
- edencommon.dev
- fb303
- fb303.dev
- fbthrift
- fbthrift.lib
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- mailmanPackages.postorius
- mailmanPackages.postorius.dist
- pretix
- pretix.dist
- python313Packages.pywatchman
- python313Packages.pywatchman.dist
- python314Packages.pywatchman
- python314Packages.pywatchman.dist
- rs-git-fsmonitor
- watchman

  :white_check_mark: 11 packages built:

- fizz
- fizz.bin
- fizz.dev
- folly
- folly.dev
- mvfst
- mvfst.bin
- mvfst.dev
- wangle
- wangle.dev
- wdt

---

Error logs: `x86_64-linux`

fbthrift
<pre>  167 | FOLLY_NODISCARD auto makeOrderedHashGuard(Accumulator&amp; accumulator) {
      | ^~~~~~~~~~~~~~~
      | FMT_NODISCARD
/build/source/./thrift/lib/cpp2/op/DeterministicAccumulator.h:173:1: error: &#x27;FOLLY_NODISCARD&#x27; does not name a type; did you mean &#x27;FMT_NODISCARD&#x27;?
  173 | FOLLY_NODISCARD auto makeUnorderedHashGuard(Accumulator&amp; accumulator) {
      | ^~~~~~~~~~~~~~~
      | FMT_NODISCARD
In file included from /build/source/./thrift/lib/cpp2/op/detail/Hash.h:24:
/build/source/./thrift/lib/cpp2/op/detail/HashProtocol.h:76:1: error: &#x27;FOLLY_NODISCARD&#x27; does not name a type; did you mean &#x27;FMT_NODISCARD&#x27;?
   76 | FOLLY_NODISCARD auto makeContainerHashGuard(Accumulator&amp; acc, uint32_t size) {
      | ^~~~~~~~~~~~~~~
      | FMT_NODISCARD
/build/source/./thrift/lib/cpp2/op/detail/Hash.h: In member function &#x27;auto apache::thrift::op::detail::Hash&lt;Tag, Hasher&gt;::operator()(const T&amp;) const&#x27;:
/build/source/./thrift/lib/cpp2/op/detail/Hash.h:89:24: error: there are no arguments to &#x27;makeDeterministicAccumulator&#x27; that depend on a template parameter, so a declaration of &#x27;makeDeterministicAccumulator&#x27; must be available [-Wtemplate-body]
   89 |     auto accumulator = makeDeterministicAccumulator&lt;
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   90 |         std::conditional_t&lt;std::is_void_v&lt;Hasher&gt;, StdHasher, Hasher&gt;&gt;();
      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/./thrift/lib/cpp2/op/detail/Hash.h:89:24: note: (if you use &#x27;-fpermissive&#x27;, G++ will accept your code, but allowing the use of an undeclared name is deprecated)
ninja: build stopped: subcommand failed.</pre>
