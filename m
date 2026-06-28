From: "Sm00shed" <Sm00shed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnum4: x86_64-darwin build failure with macOS 15.4+ SDK
Date: Sun, 28 Jun 2026 19:30:33 +0000
Message-ID: <536413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536413
X-GitHub-Login: Sm00shed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

1. On x86_64-darwin (Intel Mac) with macOS 15.7.7
2. Run: nix develop github:Sm00shed/ladybird-flake  (or any expression that requires a local build of gnum4)
3. gnum4 fails to build

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
spawni.c:1068:11: error: 'strchrnul' is only available on macOS 15.4 or newer [-Werror,-Wunguarded-availability-new]
 1068 |       p = strchrnul (path, ':');
      |           ^~~~~~~~~
./string.h:1236:19: note: 'strchrnul' has been introduced in macOS 15.4 here, but the deployment target is macOS 14.0.0
 1236 | _GL_FUNCDECL_SYS (strchrnul, char *, (char const *__s, int __c_in),
      |                   ^
1 error generated.
make[3]: *** [Makefile:6364: libm4_a-spawni.o] Error 1
```

### Additional context

On x86_64-darwin with macOS 15.7.7, gnum4 fails to build locally because gnulib's spawni.c calls strchrnul(), which is declared API_AVAILABLE(macos(15.4)) in the macOS SDK. The cc-wrapper sets -Werror=unguarded-availability-new, turning the availability warning into a hard error. The deployment target is macOS 14.0.

The nixpkgs-26.05 jobset does not exist on Hydra for x86_64-darwin (https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05/gnum4.x86_64-darwin  404). Hydra builds gnum4 only on nixpkgs:unstable (https://hydra.nixos.org/job/nixpkgs/trunk/gnum4.x86_64-darwin). Therefore no cached binary is available for 26.05 users, forcing a local build which fails on macOS 15.4+.

Proposed fix: add ac_cv_func_strchrnul=no to configureFlags on Darwin.
This tells gnulib strchrnul is unavailable so it uses its own fallback.

26.05 is the last release supporting x86_64-darwin - it should remain buildable for users still on this platform until end-of-support at end of 2026.

### System metadata

evaluation warning: Nixpkgs 26.05 will be the last release to support x86_64-darwin; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.05
these 4 paths will be fetched (1.6 MiB download, 7.1 MiB unpacked):
  /nix/store/v65d3766jzb0qpvh11dgkvwmxjj5dh7y-DarwinTools-1
  /nix/store/93lxfa3hg9944zd0wsb2pvy20l9p0z1n-bash-interactive-5.3p9
  /nix/store/s2l282g7l9xjxy1d91h86qvh0qgg3nyk-nix-info
  /nix/store/a4y8ba9j0zczx43ba5ai0dc89fpvikhp-readline-8.3p3
copying path '/nix/store/v65d3766jzb0qpvh11dgkvwmxjj5dh7y-DarwinTools-1' from 'https://cache.nixos.org/'...
copying path '/nix/store/a4y8ba9j0zczx43ba5ai0dc89fpvikhp-readline-8.3p3' from 'https://cache.nixos.org/'...
copying path '/nix/store/93lxfa3hg9944zd0wsb2pvy20l9p0z1n-bash-interactive-5.3p9' from 'https://cache.nixos.org/'...
copying path '/nix/store/s2l282g7l9xjxy1d91h86qvh0qgg3nyk-nix-info' from 'https://cache.nixos.org/'...
- system: "x86_64-darwin"
- host os: Darwin 24.6.0, macOS 15.7.7
- multi-user?: yes
- sandbox: no
- version: nix-env (Nix) 2.34.7
- channels(root): "nixpkgs"
- nixpkgs: /nix/store/7ayni2zj0xi0fdwzmdy5alqbq6cl7ivi-nixpkgs/nixpkgs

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
GitHub: https://github.com/NixOS/nixpkgs/issues/536413
