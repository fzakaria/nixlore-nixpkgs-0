From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] gccrs, gcobol, ga68: improve support and package
Date: Mon, 06 Apr 2026 22:46:52 +0000
Message-ID: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr improves the `gcc` build scripts to improve the support for building `gcobol` and `gccrs`, including packaging them for use. Currently I cannot evaluate the `gccrs` package, but I can evaluate the `gccrs15` package, even though they are the same? There's some error in #332738 that I can't fully solve myself so would love help from others.

Edit: thanks to the wonderful explanation of @sternenseemann, `gccrs` now evaluates, and so this pr is ready for review!

Edit 2: This PR has now been added upon to also init the new Algol68 frontend, ga68

For testing, the following is a simple hello world program in cobol, mind the indentation, it is correct, even though it is weird.
```cobol
      *> A SIMPLE HELLO WORLD PROGRAM
       IDENTIFICATION DIVISION.
       PROGRAM-ID. hello.
       PROCEDURE DIVISION.
           DISPLAY "Hello World!".
           STOP RUN.
```
`gccrs` is very incomplete right now on the provided `gcc` versions, it cannot compile `core` or `std`, so no I/O is available, and I haven't been able to properly get the extern bindings to have it call `putstr` to make hello world work properly. Instead, the following program, when compiled with `gccrs`, exits with status code 2:
```rust
fn main() -> isize {
    let v: isize = 1 + 1;
    return v;
}
```
An example algol68 program is below, for testing. Save it as `hello.a68` and compile it with `ga68` to test it's functionality
```algol68
begin
  puts ("Hello World!'n")
end
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/507407
base-commit: 386b5470735503544bd44058fda110f118ea5819
