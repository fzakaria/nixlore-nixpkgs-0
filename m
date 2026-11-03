From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] babashka: statically link libffi
Date: Tue, 03 Nov 2026 17:51:10 +0000
Message-ID: <582764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582764
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Borkdude mentioned in #babashka on Clojurians Slack that we're not statically linking libffi (as the upstream build does), so `babashka.ffi` is not fully functional. He must have been testing on macOS, as I don't think it works at all on Linux currently. Here's the test case he gave me, run with the current version and the fixed version (I also used it as the basis of the test I added to the derivation):

Current (darwin):
```
❯ bb describe | grep libffi
 :libffi/version     nil
❯ bb -e "(require '[babashka.ffi :refer [defcfn]]) (defcfn c-printf \"printf\" [:string :&] :int) (c-printf \"%s: %.0f\n\" \"count\" 42.0)"
----- Error --------------------------------------------------------------------
Type:     clojure.lang.ExceptionInfo
Message:  babashka.ffi: unsupported signature: printf [:string :&] -> :int. a variadic call in a native image goes through libffi, and this build has none. Workaround: call through libffi (examples/libffi.clj shows how). Please report this signature in a babashka issue; it can likely be supported.
```
Current (linux):
```
❯ nix run nixpkgs#babashka describe | grep ffi
❯ bb -e "(require '[babashka.ffi :refer [defcfn]]) (defcfn c-printf \"printf\" [:string :&] :int) (c-printf \"%s: %.0f\n\" \"count\" 42.0)"
----- Error --------------------------------------------------------------------
Type:     java.io.FileNotFoundException
Message:  Could not locate babashka/ffi.bb, babashka/ffi.clj or babashka/ffi.cljc on classpath.
Location: NO_SOURCE_PATH:1:1

----- Context ------------------------------------------------------------------
1: (require '[babashka.ffi :refer [defcfn]]) (defcfn c-printf "printf" [:string :&] :int) (c-printf "%s: %.0f\n" "count" 42.0)
   ^--- Could not locate babashka/ffi.bb, babashka/ffi.clj or babashka/ffi.cljc on classpath.

----- Stack trace --------------------------------------------------------------
babashka.main/exec/fn--29784/load-fn--29795 - <built-in>
clojure.core/require                        - clojure/core.clj:6066:1
user                                        - NO_SOURCE_PATH:1:1
```
Fixed (works on linux and darwin):
```
❯ /nix/store/m33xk3gfswrhzpfbb0l876lgzg7s7yil-babashka-1.13.226/bin/bb describe | grep libffi
 :libffi/version     "3.8.0"
❯ /nix/store/m33xk3gfswrhzpfbb0l876lgzg7s7yil-babashka-1.13.226/bin/bb -e "(require '[babashka.ffi :refer [defcfn]]) (defcfn c-printf \"printf\" [:string :&] :int) (c-printf \"%s: %.0f\n\" \"count\" 42.0)"
count: 42
10
```
I've copied everything the upstream build does for libffi, as recommended by borkdude:
https://github.com/babashka/babashka/blob/master/script/compile#L71
https://github.com/babashka/babashka/blob/master/script/compile#L78-L84
https://github.com/babashka/babashka/blob/master/script/libffi_archive.sh#L31

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582764
base-commit: 5cbc1f67d050c249d039bb0642b547ff29fc6f3c
