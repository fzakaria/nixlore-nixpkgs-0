From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustdesk-flutter: 1.4.5 -> 1.4.9
Date: Mon, 13 Jul 2026 13:35:33 +0000
Message-ID: <541451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541451
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream `pubspec.lock` omits `flutter_test` and its transitive SDK dependencies (`fake_async`, `leak_tracker*`, `vm_service`, `_macros`, `macros`) because those are normally resolved by `flutter pub get` at build time. Since the Nix build invokes `build_runner` directly without `flutter pub get`, these entries are added explicitly to keep the
package graph resolvable.

Build-time consequence without them:
```bash
error: Cannot build '/nix/store/7sv8rsrdvh7j9xyprxnq8w8fmczddzhv-rustdesk-1.4.9.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/qw7bb4pxjkbznffgrn7sc6s2xnpw3v2p-rustdesk-1.4.9-debug
         /nix/store/y0xr073win02icwy9y4gbpx69w1f51x6-rustdesk-1.4.9-pubcache
         /nix/store/zpplhmnb37qax4dnsckd2zgb5nqh5lrx-rustdesk-1.4.9
       Last 25 log lines:
       > [WARNING]: No definition found for declaration - (Cursor) spelling: Display, kind: 2, kindSpelling: StructDecl, type: 105, typeSpelling: struct Display, usr: c:@S@Display
       > [WARNING]: No definition found for declaration - (Cursor) spelling: Display, kind: 2, kindSpelling: StructDecl, type: 105, typeSpelling: struct Display, usr: c:@S@Display
       > [WARNING]: No definition found for declaration - (Cursor) spelling: Display, kind: 2, kindSpelling: StructDecl, type: 105, typeSpelling: struct Display, usr: c:@S@Display
       > [WARNING]: No definition found for declaration - (Cursor) spelling: Display, kind: 2, kindSpelling: StructDecl, type: 105, typeSpelling: struct Display, usr: c:@S@Display
       > [WARNING]: No definition found for declaration - (Cursor) spelling: Display, kind: 2, kindSpelling: StructDecl, type: 105, typeSpelling: struct Display, usr: c:@S@Display
       > [WARNING]: No definition found for declaration - (Cursor) spelling: Display, kind: 2, kindSpelling: StructDecl, type: 105, typeSpelling: struct Display, usr: c:@S@Display
       > [WARNING]: Generated declaration '_Dart_Handle' start's with '_' and therefore will be private.
       > Finished, Bindings generated in /build/.tmpkUpnvb
       > the path is "/build/.tmpLeyD6q.h"
       > 2026/07/13 13:27:24 [INFO] Phase: Running build_runner
       > 2026/07/13 13:27:24 [INFO] Running build_runner at /build/source/flutter
       > Unhandled exception:
       > Bad state: Dependency flutter_test of flutter_hbb not present, please run `dart pub get` or `flutter pub get` to fetch dependencies.
       > #0      PackageGraph.forPath.packageNode (package:build_runner_core/src/package_graph/package_graph.dart:141:9)
       > #1      PackageGraph.forPath.<anonymous closure> (package:build_runner_core/src/package_graph/package_graph.dart:155:20)
       > #2      MappedListIterable.elementAt (dart:_internal/iterable.dart:442:31)
       > #3      ListIterator.moveNext (dart:_internal/iterable.dart:371:26)
       > #4      List.addAll (dart:core-patch/growable_array.dart:330:17)
       > #5      PackageGraph.forPath (package:build_runner_core/src/package_graph/package_graph.dart:151:27)
       > <asynchronous suspension>
       > #6      main (file:///nix/store/f3j76xg3a8ch7309x1gxnrsxpdbvbdh1-pub-build_runner-2.5.4/bin/build_runner.dart:27:5)
       > <asynchronous suspension>
       > 2026/07/13 13:27:37 [WARN] command=cd "/build/source/flutter" && "sh" "-c" "\"build_runner\" \"build\" \"--delete-conflicting-outputs\" \"--enable-experiment=class-modifiers\"" stdout= stderr=
       > 2026/07/13 13:27:37 [ERROR] Fatal error encountered. Rerun with RUST_BACKTRACE=1 or RUST_BACKTRACE=full for more details.
       > Error: Failed to run build_runner for /build/source/flutter:
       For full logs, run:
         nix log /nix/store/7sv8rsrdvh7j9xyprxnq8w8fmczddzhv-rustdesk-1.4.9.drv
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/541451
base-commit: 7f59d45827a4b1ca15f48db6802a8276043c8701
