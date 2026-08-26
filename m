From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: delly
Date: Wed, 26 Aug 2026 19:46:51 +0000
Message-ID: <556820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556820
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build 'nixpkgs/c387c74648bc14fb5ebdb72a1703a9ad64e03777#delly'

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343477934

### Relevant log output
```console
src/asmode.h:557:11: note: in instantiation of function template specialization 'torali::runAsm<torali::AsmConfig>' requested here
  557 |    return runAsm(c);
      |           ^
src/modvcf.h:147:29: error: no template named 'void_t' in namespace 'std'; did you mean 'boost::void_t'?
  147 |   struct _HasMinCpgDepth<T, std::void_t<decltype(std::declval<T>().minCpgDepth)>> : std::true_type {};
      |                             ^~~~~~~~~~~
      |                             boost::void_t
/nix/store/z7naygpn4l6zw5pmcx6xp6dz60sd9p5j-boost-1.89.0-dev/include/boost/type_traits/make_void.hpp:25:1: note: 'boost::void_t' declared here
   25 | using void_t = typename make_void<Ts...>::type;
      | ^
In file included from src/delly.cpp:14:
In file included from src/delly.h:37:
src/modvcf.h:151:8: warning: constexpr if is a C++17 extension [-Wc++17-extensions]
  151 |     if constexpr (_HasMinCpgDepth<T>::value) return c.minCpgDepth;
      |        ^
```
### Additional context

* per hydra, broken on `aarch64-darwin` since 2026-06-22 (https://hydra.nixos.org/job/nixpkgs/unstable/delly.aarch64-darwin)

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/p9br0y2kmil5j5k85jczva3kdqy6hmnj-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/556820
