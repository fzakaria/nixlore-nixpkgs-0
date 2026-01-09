From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnat-bootstrap14: mere inclusion breaks all c++ compilation
Date: Fri, 09 Jan 2026 11:52:31 +0000
Message-ID: <478382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478382
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The mere inclusion of gnat-bootstrap14 causes gnat-bootstrap14's C++ headers to be used instead of gcc14Stdenv's, causing a build failure in pretty much any codebase that has both Ada and C++.

See: https://github.com/nixos/nixpkgs/issues/469109, but also gnat15 has the same issue.

### Steps to reproduce

This is as minimal as I could get the reproducer, but `nix-build -A gnat14` also works.
```bash
cat <<DERIVATION | nix-build -
{pkgs ? import ./. {}}:
with pkgs; gcc14Stdenv.mkDerivation {
  name = "test";

  unpackPhase = ''
    cat > test.cc <<CXX_CODE
    #include <mutex>

    int main() {}
    CXX_CODE
  '';

  nativeBuildInputs = [gnat-bootstrap14];

  buildPhase = "c++ test.cc";
}
DERIVATION
```
### Expected behaviour

Ideally C++ code should still compile.

### Screenshots

_No response_

### Relevant log output
```console
/nix/store/ack5s82rrdy9m46hj56v941bpplgwvcq-gnat-bootstrap-14.2.0-1/include/c++/14.2.0/bits/std_mutex.h:206:32: error: cannot convert '<brace-enclosed initializer list>' to 'unsigned int' in initialization
       >   206 |     __gthread_cond_t _M_cond = __GTHREAD_COND_INIT;
       >       |
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.0-37-generic, Ubuntu, 25.04 (Plucky Puffin), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: aarch64-linux
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/donn.linux/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/1vks5s6rhfardqvzzzc1ca43jfh31bsi-lix-2.94.0/share`
 - nixpkgs: `/nix/store/a47in4d39ig0vxdv8p3lsxbllpl1vvny-source`

### Notify maintainers

I apologise, but I can't figure out how to tag the gcc team.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478382
