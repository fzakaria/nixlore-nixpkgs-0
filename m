From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2025.10.13.00 -> 2025.12.01.00
Date: Thu, 11 Dec 2025 07:36:43 +0000
Message-ID: <466393.c3640633695@nixpkgs.nixlore.dev>
In-Reply-To: <466393@nixpkgs.nixlore.dev>
References: <466393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466393#issuecomment-3640633695
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466393`
Commit: `f4d535b9215d9b75883a487eb1ea09a6388dcefa`

---
### `x86_64-linux`

  :x: 25 packages failed to build:

- buck
- edencommon
- edencommon.dev
- etebase-server
- etebase-server.dist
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
- python313Packages.django_4
- python313Packages.django_4.dist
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
<pre>                 from /build/source/./thrift/lib/cpp/EventHandlerBase.h:27,
                 from /build/source/./thrift/lib/cpp/TProcessor.h:24,
                 from /build/source/./thrift/lib/cpp2/async/processor/AsyncProcessor.h:21:
/build/source/./thrift/lib/cpp/transport/THeader.h:279:26: note: declared here
  279 |   std::vector&lt;uint16_t&gt;&amp; getWriteTransforms() {
      |                          ^~~~~~~~~~~~~~~~~~
/build/source/./thrift/lib/cpp2/server/Cpp2ConnContext.h: In member function &#x27;int apache::thrift::Cpp2RequestContext::getRequestAttemptId() const&#x27;:
/build/source/./thrift/lib/cpp2/server/Cpp2ConnContext.h:776:32: warning: &#x27;bool apache::thrift::field_ref&lt;T&gt;::is_set() const [with T = const int&amp;]&#x27; is deprecated: Avoid using is_set() API for non-optional field since it&#x27;s often used incorrectly. If this is a legit use-case, please migrate to apache::thrift::is_non_optional_field_set_manually_or_by_serializer(obj.field_ref()). [-Wdeprecated-declarations]
  776 |             attemptIdRef.is_set()) {
      |             ~~~~~~~~~~~~~~~~~~~^~
In file included from /build/source/./thrift/lib/cpp2/op/detail/Clear.h:28,
                 from /build/source/./thrift/lib/cpp2/op/Clear.h:21,
                 from /build/source/./thrift/lib/cpp2/Adapter.h:21,
                 from /build/source/./thrift/lib/cpp2/gen/module_types_h.h:34,
                 from /build/source/build/thrift/lib/thrift/gen-cpp2/RpcMetadata_types.h:10,
                 from /build/source/./thrift/lib/cpp/transport/THeader.h:33:
/build/source/./thrift/lib/cpp2/FieldRef.h:162:20: note: declared here
  162 |   FOLLY_ERASE bool is_set() const noexcept {
      |                    ^~~~~~
ninja: build stopped: subcommand failed.</pre>
