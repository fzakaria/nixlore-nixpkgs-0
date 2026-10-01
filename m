From: "Lhcfl" <Lhcfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rxvt-unicode-unwrapped
Date: Thu, 01 Oct 2026 05:48:59 +0000
Message-ID: <568896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568896
X-GitHub-Login: Lhcfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Build the package:
   ```console
   $ nix build github:NixOS/nixpkgs/b4fd65b198c599cbe814fcb9f42d25d021595ec9#rxvt-unicode-unwrapped
   ```
   It fails while compiling `rxvt-unicode-unwrapped-9.31` (`rxvttoolkit.C`).

2. Minimal reproduction (only requires system GCC 16, no nixpkgs needed):
   ```console
   $ cat > lerp.cc <<'EOF'
   #include <math.h>
   template<typename T, typename U, typename P>
   static inline T lerp (T a, U b, P p) { return (long(a) * long(100 - p) + long(b) * long(p) + 50) / 100; }
   int main() { volatile int x = 5; int r = lerp<int,int,int>(0, 100, x); return r; }
   EOF
   $ g++ -std=gnu++20 -c lerp.cc   # error: call of overloaded 'lerp<int, int, int>(int, int, volatile int&)' is ambiguous
   $ g++ -std=gnu++17 -c lerp.cc   # OK
   ```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347272971

### Relevant log output
```console
rxvttoolkit.C:837:33: error: call of overloaded 'lerp<int, int, int>(int, rgba::<unnamed enum>, uint16_t&)' is ambiguous
    • candidate 1: 'constexpr __gnu_cxx::__promoted_t<_Tp, _Up, _Vp> std::lerp(_Tp, _Up, _Vp) [with _Tp = int; _Up = int; _Vp = int]'
      /nix/store/...-gcc-16.2.0/include/c++/16.2.0/cmath:3870:5
    • candidate 2: 'T lerp(T, U, P) [with T = int; U = int; P = int]'
      ./rxvtutil.h:24:1
rxvttoolkit.C:984:12: error: call of overloaded 'lerp(uint16_t&, const uint16_t&, int&)' is ambiguous
...
make[1]: *** [Makefile:61: rxvttoolkit.o] Error 1
make: *** [Makefile:37: all] Error 1
```
### Additional context

This is not a flaky failure. It is a name collision exposed by GCC 16 raising the default C++ standard:

1. GCC 16 changed the default `-std` from `gnu++17` to `gnu++20`. Measured:
   - GCC 15.3: `__cplusplus == 201703L`
   - GCC 16.2: `__cplusplus == 202002L`
2. libstdc++'s `<math.h>` includes `<cmath>` in C++ mode and contains:
   ```cpp
   #if __cplusplus > 201703L
   using std::lerp;   // math.h:183
   #endif // C++20
   ```
   So only with C++20 and later does `std::lerp` (including the `__gnu_cxx::__promoted_t` integral overload) get pulled into the global namespace.
3. rxvt defines a global `lerp(T, U, P)` in `src/rxvtutil.h:24`, and `rxvttoolkit.C` calls `lerp(...)` unqualified. Under C++20 both `std::lerp` and rxvt's own `lerp` are viable, producing the ambiguity.

Upstream rxvt-unicode 9.31 has not fixed this yet; using `-std=gnu++17` verifies/works around it.

**Suggested fixes (for discussion):**
- Upstream proper fix: rename rxvt's `lerp` or qualify it, so it no longer collides with `std::lerp`.
- nixpkgs workaround: set `CXXFLAGS = [ "-std=gnu++17" ];` for `rxvt-unicode-unwrapped`, or carry a patch that renames the function.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20260929.b4fd65b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.3`
 - nixpkgs: `/nix/store/b54nhac0czv6fq1wr72gna7vkjxfnbk9-source`

### Notify maintainers

@rnhmjoj

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

**AI assistance disclosure (required by the automation/AI policy):** The root-cause analysis, minimal reproduction, and draft of this report were prepared with the help of an AI coding assistant (Pi). The submitter has independently reviewed every claim and reproduced and explained the failure both locally and on Hydra.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568896
