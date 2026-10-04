From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] faust2: Drop unneeded `vim` build input
Date: Sun, 04 Oct 2026 23:12:42 +0000
Message-ID: <570311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570311
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT `vim` has never been necessary to build `faust2`.

Even going back to the year 2015, while `vim` was added in cec8303926256796788b2eade9c4688f409ccfec, there was no rationale in the related PR (#11096), and a cursory look at the closest tag on GitHub (v2-0-a49) shows this was the same as currently: vim *is* listed as a “`Build-Depends`” in the Debian packaging, but there's no traces of it being actually required.

In any case, building today in 2026 the derivation without the `vim` input results in the same contents.

This was highlighted in a system where `vim` had been removed *with ~~prejudice~~ `throw`* from ever being relied on, for security purposes.

This was all confirmed using `diffoscope`. All the changes are in the

`nix-diff` and `diffoscope` output
```
 $ nix-diff /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9 /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9
- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9:{out}
+ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9:{out}
• The set of input derivation names do not match:
    - vim-9.2.0782
• The environments do not match:
    nativeBuildInputs=''
    [...]
''

 $ diffoscope --diff-context 0 /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9 /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9
--- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9
+++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9
│   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin
├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin
│ │   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/faust2atomsnippets
│ ├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/faust2atomsnippets
│ │ @@ -3,2 +3,2 @@
│ │ +PATH=${PATH/':''/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'':'/':'}
│ │ +PATH='/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'':'/':'}
│ │ -PATH='/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'$PATH
│ │ @@ -8 +8 @@
│ │ +exec -a "$0" "/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/.faust2atomsnippets-wrapped"  "$@"
│ │ -exec -a "$0" "/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/.faust2atomsnippets-wrapped"  "$@"
│ │   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/faust2csvplot
│ ├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/faust2csvplot
│ │ @@ -3,2 +3,2 @@
│ │ +PATH=${PATH/':''/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'':'/':'}
│ │ +PATH='/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'':'/':'}
│ │ -PATH='/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'$PATH
│ │ @@ -8 +8 @@
│ │ +exec -a "$0" "/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/.faust2csvplot-wrapped"  "$@"
│ │ -exec -a "$0" "/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/.faust2csvplot-wrapped"  "$@"
│ │   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/faust2graph
│ ├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/faust2graph
│ │ @@ -3,2 +3,2 @@
│ │ +PATH=${PATH/':''/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'':'/':'}
│ │ +PATH='/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'':'/':'}
│ │ -PATH='/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'$PATH
│ │ @@ -8 +8 @@
│ │ +exec -a "$0" "/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/.faust2graph-wrapped"  "$@"
│ │ -exec -a "$0" "/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/.faust2graph-wrapped"  "$@"
│ │   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/faust2graphviewer
│ ├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/faust2graphviewer
│ │ @@ -3,2 +3,2 @@
│ │ +PATH=${PATH/':''/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'':'/':'}
│ │ +PATH='/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'':'/':'}
│ │ -PATH='/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'$PATH
│ │ @@ -8 +8 @@
│ │ +exec -a "$0" "/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/.faust2graphviewer-wrapped"  "$@"
│ │ -exec -a "$0" "/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/.faust2graphviewer-wrapped"  "$@"
│ │   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/faust2md
│ ├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/faust2md
│ │ @@ -3,2 +3,2 @@
│ │ +PATH=${PATH/':''/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'':'/':'}
│ │ +PATH='/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'':'/':'}
│ │ -PATH='/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'$PATH
│ │ @@ -8 +8 @@
│ │ +exec -a "$0" "/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/.faust2md-wrapped"  "$@"
│ │ -exec -a "$0" "/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/.faust2md-wrapped"  "$@"
│ │   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/faust2plot
│ ├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/faust2plot
│ │ @@ -3,2 +3,2 @@
│ │ +PATH=${PATH/':''/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'':'/':'}
│ │ +PATH='/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'':'/':'}
│ │ -PATH='/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'$PATH
│ │ @@ -8 +8 @@
│ │ +exec -a "$0" "/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/.faust2plot-wrapped"  "$@"
│ │ -exec -a "$0" "/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/.faust2plot-wrapped"  "$@"
│ │   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/faust2sig
│ ├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/faust2sig
│ │ @@ -3,2 +3,2 @@
│ │ +PATH=${PATH/':''/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'':'/':'}
│ │ +PATH='/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'':'/':'}
│ │ -PATH='/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'$PATH
│ │ @@ -8 +8 @@
│ │ +exec -a "$0" "/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/.faust2sig-wrapped"  "$@"
│ │ -exec -a "$0" "/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/.faust2sig-wrapped"  "$@"
│ │   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/faust2sigviewer
│ ├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/faust2sigviewer
│ │ @@ -3,2 +3,2 @@
│ │ +PATH=${PATH/':''/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'':'/':'}
│ │ +PATH='/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'':'/':'}
│ │ -PATH='/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'$PATH
│ │ @@ -8 +8 @@
│ │ +exec -a "$0" "/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/.faust2sigviewer-wrapped"  "$@"
│ │ -exec -a "$0" "/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/.faust2sigviewer-wrapped"  "$@"
│ │   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/faust2svg
│ ├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/faust2svg
│ │ @@ -3,2 +3,2 @@
│ │ +PATH=${PATH/':''/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'':'/':'}
│ │ +PATH='/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'':'/':'}
│ │ -PATH='/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'$PATH
│ │ @@ -8 +8 @@
│ │ +exec -a "$0" "/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/.faust2svg-wrapped"  "$@"
│ │ -exec -a "$0" "/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/.faust2svg-wrapped"  "$@"
│ │   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/faust2svgplot
│ ├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/faust2svgplot
│ │ @@ -3,2 +3,2 @@
│ │ +PATH=${PATH/':''/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'':'/':'}
│ │ +PATH='/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'':'/':'}
│ │ -PATH='/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'$PATH
│ │ @@ -8 +8 @@
│ │ +exec -a "$0" "/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/.faust2svgplot-wrapped"  "$@"
│ │ -exec -a "$0" "/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/.faust2svgplot-wrapped"  "$@"
│ │   --- /nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/faust2wwise.cmd
│ ├── +++ /nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/faust2wwise.cmd
│ │ @@ -3,2 +3,2 @@
│ │ +PATH=${PATH/':''/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'':'/':'}
│ │ +PATH='/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'':'/':'}
│ │ -PATH='/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin'$PATH
│ │ @@ -8 +8 @@
│ │ +exec -a "$0" "/nix/store/zfrpi7lpxm4061li3crqbaiaxl0730ng-faust-2.85.9/bin/.faust2wwise.cmd-wrapped"  "$@"
│ │ -exec -a "$0" "/nix/store/pw2bp1614a65yf9js12brjw2m2iiznsz-faust-2.85.9/bin/.faust2wwise.cmd-wrapped"  "$@"
```
## Things done

I have not tested the package functionalities, since the diffoscope output shows it is equivalent.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570311
base-commit: 41a5f2d024c835b961344e9251113613492170cf
