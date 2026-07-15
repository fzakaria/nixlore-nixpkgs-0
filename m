From: "wo2wz" <wo2wz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lttng-tools
Date: Wed, 15 Jul 2026 02:42:37 +0000
Message-ID: <542041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542041
X-GitHub-Login: wo2wz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. build lttng-tools as of nixpkgs 0bb7ec54c8483066ec9d7720e780a5caa71f8612 (from hydra job)
2. kaboom

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336762448

### Relevant log output
```console
Making all in lttng-sessiond
make[3]: Entering directory '/build/lttng-tools-2.14.1/src/bin/lttng-sessiond'
  CXX      main.o
  CXX      utils.lo
  CXX      trace-kernel.lo
  CXX      kernel.lo
  CXX      condition-internal.lo
  CXX      context.lo
  CXX      channel.lo
  CXX      event.lo
channel.cpp: In function 'lttng_channel* trace_ust_channel_to_lttng_channel(const ltt_ust_channel*)':
channel.cpp:598:65: error: 'const struct lttng_ust_abi_channel_attr' has no member named 'u'
  598 |         lttng_channel_set_blocking_timeout(channel, uchan->attr.u.s.blocking_timeout);
      |                                                                 ^
channel.cpp:603:29: error: 'const struct lttng_ust_abi_channel_attr' has no member named 'u'
  603 |         switch (uchan->attr.u.s.type) {
      |                             ^
In file included from ../../../src/common/common.hpp:12,
                 from snapshot.hpp:13,
                 from consumer.hpp:12,
                 from trace-kernel.hpp:11,
                 from channel.hpp:11,
                 from channel.cpp:11:
channel.cpp:612:54: error: 'const struct lttng_ust_abi_channel_attr' has no member named 'u'
  612 |                         static_cast<int>(uchan->attr.u.s.type));
      |                                                      ^
../../../src/common/error.hpp:142:79: note: in definition of macro '__lttng_print'
  142 |                         fprintf((type) == PRINT_MSG ? stdout : stderr, fmt, ##args); \
      |                                                                               ^~~~
../../../src/common/error.hpp:304:25: note: in expansion of macro 'ERR'
  304 |                         ERR("%s", lttng::format(format_str, ##args).c_str());                     \
      |                         ^~~
channel.cpp:611:17: note: in expansion of macro 'ERR_FMT'
  611 |                 ERR_FMT("Unknown channel allocation policy: {}",
      |                 ^~~~~~~
At global scope:
cc1plus: note: unrecognized command-line option '-Wno-gnu-folding-constant' may have been intended to silence earlier diagnostics
cc1plus: note: unrecognized command-line option '-Wno-incomplete-setjmp-declaration' may have been intended to silence earlier diagnostics
make[3]: *** [Makefile:955: channel.lo] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/build/lttng-tools-2.14.1/src/bin/lttng-sessiond'
make[2]: *** [Makefile:591: all-recursive] Error 1
make[2]: Leaving directory '/build/lttng-tools-2.14.1/src/bin'
make[1]: *** [Makefile:584: all-recursive] Error 1
make[1]: Leaving directory '/build/lttng-tools-2.14.1/src'
make: *** [Makefile:704: all-recursive] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260714.18b9261`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/klbzxibpzfh6qqvn78axh0373zl4kkrh-source`

### Notify maintainers

@bjornfor

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/542041
