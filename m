From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lib45d
Date: Sun, 20 Sep 2026 18:24:18 +0000
Message-ID: <565301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565301
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

fail https://hydra.nixos.org/build/345597674#tabs-build-deps

last success https://hydra.nixos.org/build/342009213#tabs-build-deps

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345597674#tabs-build-deps

### Relevant log output

```console
error: Cannot build '/nix/store/frs72w3sqw8vjc52fsfl1n1242w5n3mx-lib45d-0.3.6.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/p1ldmckh5w6raqmvrxp9d4ws6r5744rg-lib45d-0.3.6
       Last 22 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/jvms445xwrfn0737rdjysjqqbqz4fkk5-lib45d
       > source root is lib45d
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/svx59425zxp552p2b8gm11qj5r09b56i-bash-5.3p15/bin/bash
       > mkdir -p build/
       > g++ -Wall -Wextra -Isrc/incl -fpic -std=c++11   -c src/impl/quota.cpp -o build/quota.o
       > mkdir -p build/
       > g++ -Wall -Wextra -Isrc/incl -fpic -std=c++11   -c src/impl/config_parser.cpp -o build/config_parser.o
       > mkdir -p build/
       > g++ -Wall -Wextra -Isrc/incl -fpic -std=c++11   -c src/impl/parser_functions.cpp -o build/parser_functions.o
       > mkdir -p build/
       > g++ -Wall -Wextra -Isrc/incl -fpic -std=c++11   -c src/impl/bytes.cpp -o build/bytes.o
       > src/impl/bytes.cpp: In member function 'std::string ffd::Bytes::get_str(PrefixType, int) const':
       > src/impl/bytes.cpp:44:27: error: aggregate 'std::stringstream formatted_ss' has incomplete type and cannot be defined
       >    44 |         std::stringstream formatted_ss;
       >       |                           ^~~~~~~~~~~~
       > make: *** [Makefile:40: build/bytes.o] Error 1
```

### Additional context

seems to have started failing after gcc-15.2.0 bumped to gcc-15.3.0. switching to gcc14 and it compiles again. looking to fix with patch properly shortly

### System metadata

----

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
GitHub: https://github.com/NixOS/nixpkgs/issues/565301
