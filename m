From: "petekubiak" <petekubiak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gcc13 on aarch64-darwin
Date: Fri, 26 Jun 2026 09:51:05 +0000
Message-ID: <535569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535569
X-GitHub-Login: petekubiak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Run the following flake on an `aarch64-darwin` system:

```
{
  description = "Gcc13 dev environment";

  inputs = {
    nixpkgs.url = "github:NixOs/nixpkgs/nixos-26.05";
  };

  outputs = { self, nixpkgs }: 
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forEachSupportedSystem = f:
        nixpkgs.lib.genAttrs supportedSystems
          (system: f {
            pkgs = import nixpkgs { inherit system; };
          });
    in
    {
      devShells = forEachSupportedSystem ({ pkgs }: {
        default = pkgs.mkShell {
          packages = [
            pkgs.gcc13
          ];
        };
      });
    };
}
```

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output

```console
In file included from ../../gcc-13.4.0/libcpp/directives.cc:22:
In file included from ../../gcc-13.4.0/libcpp/system.h:279:
/nix/store/rdrrlaq086albbwbm0j41nisw5qq82r7-gettext-1.0/include/libintl.h:1091:34: error: expected unqualified-id
 1091 | char *setlocale (int __category, const char *__locale)
      |                                  ^
/nix/store/rdrrlaq086albbwbm0j41nisw5qq82r7-gettext-1.0/include/libintl.h:1091:34: error: expected ')'
/nix/store/rdrrlaq086albbwbm0j41nisw5qq82r7-gettext-1.0/include/libintl.h:1091:7: note: to match this '('
 1091 | char *setlocale (int __category, const char *__locale)
      |       ^
../../gcc-13.4.0/libcpp/system.h:275:38: note: expanded from macro 'setlocale'
  275 | # define setlocale(category, locale) (locale)
      |                                      ^
```

### Additional context

I've pasted just one instance of the error here, but it is repeated many times as many files include `libintl.h`. It looks like a syntax error caused by the setlocale macro. Earlier in the build it's mentioned a couple of times:
```
...
checking for uintptr_t... checking sys/ldr.h usability... checking for setlocale... checking whether putc_unlocked is declared... yes
...
checking for setlocale... yes
...
```
but I don't know if this is relevant.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/q7ccfkxsypz1959w57yj4wisxv5rbk0z-source`

### Notify maintainers

@vcunat @Ericson2314 @balsoft @infinisil @andir @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/535569
