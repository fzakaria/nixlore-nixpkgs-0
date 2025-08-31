From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Improve pkgs/READMe.md for new users
Date: Sun, 31 Aug 2025 18:25:49 +0000
Message-ID: <438980.patch.3092b749675d@nixpkgs.nixlore.dev>
In-Reply-To: <438980@nixpkgs.nixlore.dev>
References: <438980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438980/commits/3092b749675ddd6cc62345b7f3fa04f1c3fc9b26
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix errors, circular references, and suboptimal explanations to help other new users get started.
---
 pkgs/README.md | 48 +++++++++++++++++++++++++-----------------------
 1 file changed, 25 insertions(+), 23 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 635cda46ce03..fa4c43daa11b 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -715,10 +715,12 @@ This is how the pull request looks like in this case: [https://github.com/NixOS/
 
 To run the main types of tests locally:
 
-- Run package-internal tests with `nix-build --attr pkgs.PACKAGE.passthru.tests`
-- Run [NixOS tests](https://nixos.org/manual/nixos/unstable/#sec-nixos-tests) with `nix-build --attr nixosTests.NAME`, where `NAME` is the name of the test listed in `nixos/tests/all-tests.nix`
-- Run [global package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests) with `nix-build --attr tests.PACKAGE`, where `PACKAGE` is the name of the test listed in `pkgs/test/default.nix`
-- See `lib/tests/NAME.nix` for instructions on running specific library tests
+- Run package-internal tests (when defined within the specified package) with `nix-build --attr pkgs.PACKAGE.passthru.tests`.
+- Note: Some packages contain [links to specific NixOS tests](#Linking-NixOS-module-tests-to-a-package). To run [NixOS tests](https://nixos.org/manual/nixos/unstable/#sec-nixos-tests) individually use `nix-build --attr nixosTests.NAME`. For the full list see [`nixos/tests/all-tests.nix`](../nixos/tests/all-tests.nix).
+- For some packages a global test may exist within [`pkgs/test/default.nix`](../pkgs/test/default.nix). They can be run like this: `nix-build --attr tests.PACKAGE`
+- For some libraries more tests may be defined in [`lib/tests/`](../lib/tests), where the filename is equal to the name of the libraries package followed by `.nix`. Have a look into this `.nix`-file for more specific testing instructions.
+- Try building the package similar to the instructions in the [add new package](#quick-start-to-adding-a-package) section with: `nix-build -A some-package`
+- Try run your package `sudo nixos-rebuild -I nixpkgs=/home/user/git/nixpkgs test` or in case your current system is not currently using the same 
 
 Tests are important to ensure quality and make reviews and automatic updates easy.
 
@@ -733,6 +735,25 @@ The following types of tests exists:
 
 Here in the nixpkgs manual we describe mostly _package tests_; for _module tests_ head over to the corresponding [section in the NixOS manual](https://nixos.org/manual/nixos/stable/#sec-nixos-tests).
 
+### Running package tests
+
+You can run these tests with:
+
+```ShellSession
+$ cd path/to/nixpkgs
+$ nix-build -A phoronix-test-suite.tests
+```
+
+### Examples of package tests
+
+Here are examples of package tests:
+
+- [Jasmin compile test](by-name/ja/jasmin/test-assemble-hello-world/default.nix)
+- [Lobster compile test](development/compilers/lobster/test-can-run-hello-world.nix)
+- [Spacy annotation test](development/python-modules/spacy/annotation-test/default.nix)
+- [Libtorch test](development/libraries/science/math/libtorch/test/default.nix)
+- [Multiple tests for nanopb](./by-name/na/nanopb/package.nix)
+
 ### Writing inline package tests
 
 For very simple tests, they can be written inline:
@@ -843,25 +864,6 @@ runCommand "${pname}-tests" { meta.timeout = 60; } ''
 ''
 ```
 
-### Running package tests
-
-You can run these tests with:
-
-```ShellSession
-$ cd path/to/nixpkgs
-$ nix-build -A phoronix-test-suite.tests
-```
-
-### Examples of package tests
-
-Here are examples of package tests:
-
-- [Jasmin compile test](by-name/ja/jasmin/test-assemble-hello-world/default.nix)
-- [Lobster compile test](development/compilers/lobster/test-can-run-hello-world.nix)
-- [Spacy annotation test](development/python-modules/spacy/annotation-test/default.nix)
-- [Libtorch test](development/libraries/science/math/libtorch/test/default.nix)
-- [Multiple tests for nanopb](./by-name/na/nanopb/package.nix)
-
 ### Linking NixOS module tests to a package
 
 Like [package tests][larger-package-tests] as shown above, [NixOS module tests](https://nixos.org/manual/nixos/stable/#sec-nixos-tests) can also be linked to a package, so that the tests can be easily run when changing the related package.
