From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] elmPackages.elm-verify-examples: migrate from internal node-packages.nix set
Date: Fri, 14 Nov 2025 23:10:00 +0000
Message-ID: <461751.patch.2767324cf8bb@nixpkgs.nixlore.dev>
In-Reply-To: <461751@nixpkgs.nixlore.dev>
References: <461751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461751/commits/2767324cf8bbdcaf5f7b9a800caf73a398b248f0
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |   2 +
 .../packages/elm-verify-examples/default.nix  |  50 ++++++
 .../packages/elm-verify-examples/elm-srcs.nix |  62 +++++++
 .../packages/elm-verify-examples/registry.dat | Bin 0 -> 298 bytes
 .../packages/elm-verify-examples/update.sh    |  17 ++
 .../compilers/elm/packages/node/default.nix   |  12 --
 .../elm/packages/node/node-packages.json      |   1 -
 .../elm/packages/node/node-packages.nix       | 170 ------------------
 8 files changed, 131 insertions(+), 183 deletions(-)
 create mode 100644 pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
 create mode 100644 pkgs/development/compilers/elm/packages/elm-verify-examples/elm-srcs.nix
 create mode 100644 pkgs/development/compilers/elm/packages/elm-verify-examples/registry.dat
 create mode 100755 pkgs/development/compilers/elm/packages/elm-verify-examples/update.sh

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 9517b3ebe947..696a00d1e825 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -75,6 +75,8 @@ lib.makeScope pkgs.newScope (
 
       elm-upgrade = callPackage ./packages/elm-upgrade { };
 
+      elm-verify-examples = callPackage ./packages/elm-verify-examples { };
+
       lamdera = callPackage ./packages/lamdera { };
     }
   )
diff --git a/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix b/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
new file mode 100644
index 000000000000..887eec701cc7
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-verify-examples/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  elmPackages,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "elm-verify-examples";
+  version = "6.0.3";
+
+  src = fetchFromGitHub {
+    owner = "stoeffel";
+    repo = "elm-verify-examples";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HUmIrwmJyGvkCRHRiA069Aj25WBIGtJ7DJxwwF6OvWU=";
+  };
+
+  npmDepsHash = "sha256-frNCo97GOwiClzQwRXHpqqjimJrmipsBebAshJqGZco=";
+
+  nativeBuildInputs = [
+    elmPackages.elm
+  ];
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  buildPhase = ''
+    runHook preBuild
+    make build
+    runHook postBuild
+  '';
+
+  postConfigure = (
+    elmPackages.fetchElmDeps {
+      elmPackages = import ./elm-srcs.nix;
+      elmVersion = elmPackages.elm.version;
+      registryDat = ./registry.dat;
+    }
+  );
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Verify examples in your docs";
+    homepage = "https://github.com/stoeffel/elm-verify-examples";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "elm-verify-examples";
+  };
+})
diff --git a/pkgs/development/compilers/elm/packages/elm-verify-examples/elm-srcs.nix b/pkgs/development/compilers/elm/packages/elm-verify-examples/elm-srcs.nix
new file mode 100644
index 000000000000..127f9edad352
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-verify-examples/elm-srcs.nix
@@ -0,0 +1,62 @@
+{
+
+  "elm-community/list-extra" = {
+    sha256 = "02grd0p5hc2gvdy4n723d1s28pm1grn95jrzic6jcgb26qh16vcc";
+    version = "8.7.0";
+  };
+
+  "elm/browser" = {
+    sha256 = "0nagb9ajacxbbg985r4k9h0jadqpp0gp84nm94kcgbr5sf8i9x13";
+    version = "1.0.2";
+  };
+
+  "elm/core" = {
+    sha256 = "19w0iisdd66ywjayyga4kv2p1v9rxzqjaxhckp8ni6n8i0fb2dvf";
+    version = "1.0.5";
+  };
+
+  "elm/html" = {
+    sha256 = "1n3gpzmpqqdsldys4ipgyl1zacn0kbpc3g4v3hdpiyfjlgh8bf3k";
+    version = "1.0.0";
+  };
+
+  "elm/json" = {
+    sha256 = "0kjwrz195z84kwywaxhhlnpl3p251qlbm5iz6byd6jky2crmyqyh";
+    version = "1.1.3";
+  };
+
+  "elm/regex" = {
+    sha256 = "0lijsp50w7n1n57mjg6clpn9phly8vvs07h0qh2rqcs0f1jqvsa2";
+    version = "1.0.0";
+  };
+
+  "elm/time" = {
+    sha256 = "0vch7i86vn0x8b850w1p69vplll1bnbkp8s383z7pinyg94cm2z1";
+    version = "1.0.0";
+  };
+
+  "elm/url" = {
+    sha256 = "0av8x5syid40sgpl5vd7pry2rq0q4pga28b4yykn9gd9v12rs3l4";
+    version = "1.0.0";
+  };
+
+  "elm/virtual-dom" = {
+    sha256 = "1yvb8px2z62xd578ag2q0r5hd1vkz9y7dfkx05355iiy1d7jwq4v";
+    version = "1.0.3";
+  };
+
+  "elm-explorations/test" = {
+    sha256 = "0q3bplgdd2q0zkfcbfjr44mm7ip98ijqarzzsq0kg4hvysdhhzgs";
+    version = "2.1.2";
+  };
+
+  "elm/bytes" = {
+    sha256 = "02ywbf52akvxclpxwj9n04jydajcbsbcbsnjs53yjc5lwck3abwj";
+    version = "1.0.8";
+  };
+
+  "elm/random" = {
+    sha256 = "138n2455wdjwa657w6sjq18wx2r0k60ibpc4frhbqr50sncxrfdl";
+    version = "1.0.0";
+  };
+}
diff --git a/pkgs/development/compilers/elm/packages/elm-verify-examples/registry.dat b/pkgs/development/compilers/elm/packages/elm-verify-examples/registry.dat
new file mode 100644
index 0000000000000000000000000000000000000000..988d12ad1f189a4fcc19405b80cc98ba16be8f2d
GIT binary patch
literal 298
zcmZR803Ha%z{8xHlgpk|lwV$)TExh}1Qlig39}|umZTOlGH@UZvLxphr7|+GqKIXb
z<mNEKL>R!DS+a`r^B5VKVWJ=d*@_bLQu1@rRI(POrl(e*39^)A=BA>FF_#vh+rnLz
zSyWP*n4=3e7H%1DYEG_ha(-@ZX<lYYC09;nafxnfMM+U22RqC?3<4lEsTBn|`9+B(
SnfZCeEG4PMB}|O)AOHZJT{S!a

literal 0
HcmV?d00001

diff --git a/pkgs/development/compilers/elm/packages/elm-verify-examples/update.sh b/pkgs/development/compilers/elm/packages/elm-verify-examples/update.sh
new file mode 100755
index 000000000000..2bc827f3c5ca
--- /dev/null
+++ b/pkgs/development/compilers/elm/packages/elm-verify-examples/update.sh
@@ -0,0 +1,17 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p nix-update elm2nix nixfmt
+
+set -eu -o pipefail
+
+PACKAGE_DIR=$(realpath "$(dirname "$0")")
+
+# Update version, src and npm deps
+nix-update "$UPDATE_NIX_ATTR_PATH"
+
+# Update elm deps
+cp "$(nix-build -A "$UPDATE_NIX_ATTR_PATH".src)/elm.json" elm.json
+trap 'rm -rf elm.json registry.dat &> /dev/null' EXIT
+elm2nix convert >"$PACKAGE_DIR/elm-srcs.nix"
+nixfmt "$PACKAGE_DIR/elm-srcs.nix"
+elm2nix snapshot
+cp registry.dat "$PACKAGE_DIR/registry.dat"
diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
index 92f40d36ee10..c3cff6a18b46 100644
--- a/pkgs/development/compilers/elm/packages/node/default.nix
+++ b/pkgs/development/compilers/elm/packages/node/default.nix
@@ -21,18 +21,6 @@ with elmLib;
     elm-git-install
     ;
 
-  elm-verify-examples = nodePkgs.elm-verify-examples // {
-    meta =
-      with lib;
-      nodePkgs.elm-verify-examples.meta
-      // {
-        description = "Verify examples in your docs";
-        homepage = "https://github.com/stoeffel/elm-verify-examples";
-        license = licenses.bsd3;
-        maintainers = [ maintainers.turbomack ];
-      };
-  };
-
   create-elm-app = patchNpmElm nodePkgs.create-elm-app // {
     meta =
       with lib;
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.json b/pkgs/development/compilers/elm/packages/node/node-packages.json
index 834d16602e2b..377909773f35 100644
--- a/pkgs/development/compilers/elm/packages/node/node-packages.json
+++ b/pkgs/development/compilers/elm/packages/node/node-packages.json
@@ -1,5 +1,4 @@
 [
-  "elm-verify-examples",
   "elm-xref",
   "create-elm-app",
   "elm-optimize-level-2",
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.nix b/pkgs/development/compilers/elm/packages/node/node-packages.nix
index ff2806560fd0..99f6ea1b3f74 100644
--- a/pkgs/development/compilers/elm/packages/node/node-packages.nix
+++ b/pkgs/development/compilers/elm/packages/node/node-packages.nix
@@ -2829,15 +2829,6 @@ let
         sha512 = "PYeGSEmmHM6zvoef2w8TPzlrnNpXIjTipYK780YswmIP9vjxmd6Y2a3CB2Ks6/AU8NHjZugXvo8w3oWM2qnwXA==";
       };
     };
-    "cliui-8.0.1" = {
-      name = "cliui";
-      packageName = "cliui";
-      version = "8.0.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/cliui/-/cliui-8.0.1.tgz";
-        sha512 = "BSeNnyus75C4//NQ9gQt1/csTXyo/8Sb+afLAkzAptFuMsod9HFokGNudZpi/oQV73hnVK+sR+5PVRMd+Dr7YQ==";
-      };
-    };
     "coa-2.0.2" = {
       name = "coa";
       packageName = "coa";
@@ -9966,15 +9957,6 @@ let
         sha512 = "uWjbaKIK3T1OSVptzX7Nl6PvQ3qAGtKEtVRjRuazjfL3Bx5eI409VZSqgND+4UNnmzLVdPj9FqFJNPqBZFve4w==";
       };
     };
-    "rimraf-5.0.10" = {
-      name = "rimraf";
-      packageName = "rimraf";
-      version = "5.0.10";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/rimraf/-/rimraf-5.0.10.tgz";
-        sha512 = "l0OE8wL34P4nJH/H2ffoaniAokM2qSmrtXHmlpvYr5AVVX8msAyW0l8NVJFDxlSK4u3Uh/f41cQheDVdnYijwQ==";
-      };
-    };
     "ripemd160-2.0.2" = {
       name = "ripemd160";
       packageName = "ripemd160";
@@ -12423,15 +12405,6 @@ let
         sha512 = "QC1/iN/2/RPVJ5jYK8BGttj5z83LmSKmvbvrXPNCLZSEb32KKVDJDl/MOt2N01qU2H/FkzEa9PKto1BqDjtd7Q==";
       };
     };
-    "wrap-ansi-7.0.0" = {
-      name = "wrap-ansi";
-      packageName = "wrap-ansi";
-      version = "7.0.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/wrap-ansi/-/wrap-ansi-7.0.0.tgz";
-        sha512 = "YVGIj2kamLSTxw6NsZjoBxfSwsn0ycdesmc4p+Q21c5zPuZ1pl+NfxVdxPtdHvmNVOQ6XSYG4AUtyt/Fi7D16Q==";
-      };
-    };
     "wrap-ansi-8.1.0" = {
       name = "wrap-ansi";
       packageName = "wrap-ansi";
@@ -12522,15 +12495,6 @@ let
         sha512 = "JKhqTOwSrqNA1NY5lSztJ1GrBiUodLMmIZuLiDaMRJ+itFd+ABVE8XBjOvIWL+rSqNDC74LCSFmlb/U4UZ4hJQ==";
       };
     };
-    "y18n-5.0.8" = {
-      name = "y18n";
-      packageName = "y18n";
-      version = "5.0.8";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/y18n/-/y18n-5.0.8.tgz";
-        sha512 = "0pfFzegeDWJHJIAmTLRP2DwHjdF5s7jo9tuztdQxAhINCdvS+3nGINqPd00AphqJR/0LhANUS6/+7SCb98YOfA==";
-      };
-    };
     "yallist-2.1.2" = {
       name = "yallist";
       packageName = "yallist";
@@ -12594,15 +12558,6 @@ let
         sha512 = "AX3Zw5iPruN5ie6xGRIDgqkT+ZhnRlZMLMHAs8tg7nRruy2Nb+i5o9bwghAogtM08q1dpr2LVoS8KSTMYpWXUw==";
       };
     };
-    "yargs-17.7.2" = {
-      name = "yargs";
-      packageName = "yargs";
-      version = "17.7.2";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/yargs/-/yargs-17.7.2.tgz";
-        sha512 = "7dSzzRQ++CKnNI/krKnYRV7JKKPUXMEh61soaHKg9mrWEhzFWhFnxPxGl+69cD1Ou63C13NUPCnmIcrvqCuM6w==";
-      };
-    };
     "yargs-6.6.0" = {
       name = "yargs";
       packageName = "yargs";
@@ -12621,15 +12576,6 @@ let
         sha512 = "3lbsNRf/j+A4QuSZfDRA7HRSfWrzO0YjqTJd5kjAq37Zep1CEgaYmrH9Q3GwPiB9cHyd1Y1UwggGhJGoxipbzg==";
       };
     };
-    "yargs-parser-21.1.1" = {
-      name = "yargs-parser";
-      packageName = "yargs-parser";
-      version = "21.1.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/yargs-parser/-/yargs-parser-21.1.1.tgz";
-        sha512 = "tVpsJW7DdjecAiFpbIB1e3qxIQsE6NoPc5/eTdrbbIC4h0LVsWhnoa3g+m2HclBIujHzsxZ4VJVA+GUuc2/LBw==";
-      };
-    };
     "yargs-parser-4.2.1" = {
       name = "yargs-parser";
       packageName = "yargs-parser";
@@ -12642,122 +12588,6 @@ let
   };
 in
 {
-  elm-verify-examples = nodeEnv.buildNodePackage {
-    name = "elm-verify-examples";
-    packageName = "elm-verify-examples";
-    version = "6.0.3";
-    src = fetchurl {
-      url = "https://registry.npmjs.org/elm-verify-examples/-/elm-verify-examples-6.0.3.tgz";
-      sha512 = "VgZpUwYik+d7u9ZDLhbTEMN/MIE7qJ9OQRtreGmwE9ehr+JSJvnKcpZwGILIHjiNWjZqarx4d6vA2OtLZm48AA==";
-    };
-    dependencies = [
-      sources."@isaacs/cliui-8.0.2"
-      sources."ansi-regex-5.0.1"
-      sources."ansi-styles-4.3.0"
-      sources."balanced-match-1.0.2"
-      sources."brace-expansion-2.0.2"
-      sources."chalk-4.1.2"
-      (
-        sources."cliui-8.0.1"
-        // {
-          dependencies = [
-            sources."emoji-regex-8.0.0"
-            sources."string-width-4.2.3"
-            sources."strip-ansi-6.0.1"
-            sources."wrap-ansi-7.0.0"
-          ];
-        }
-      )
-      sources."color-convert-2.0.1"
-      sources."color-name-1.1.4"
-      sources."cross-spawn-7.0.6"
-      sources."eastasianwidth-0.2.0"
-      sources."emoji-regex-9.2.2"
-      sources."escalade-3.2.0"
-      sources."foreground-child-3.3.1"
-      sources."fs-extra-11.3.0"
-      sources."get-caller-file-2.0.5"
-      sources."glob-10.4.5"
-      sources."graceful-fs-4.2.11"
-      sources."has-flag-4.0.0"
-      sources."is-fullwidth-code-point-3.0.0"
-      sources."isexe-2.0.0"
-      sources."jackspeak-3.4.3"
-      sources."jsonfile-6.1.0"
-      sources."lru-cache-10.4.3"
-      sources."minimatch-9.0.5"
-      sources."minipass-7.1.2"
-      sources."mkdirp-3.0.1"
-      sources."package-json-from-dist-1.0.1"
-      sources."path-key-3.1.1"
-      sources."path-scurry-1.11.1"
-      sources."require-directory-2.1.1"
-      sources."rimraf-5.0.10"
-      sources."shebang-command-2.0.0"
-      sources."shebang-regex-3.0.0"
-      sources."signal-exit-4.1.0"
-      sources."string-width-5.1.2"
-      (
-        sources."string-width-cjs-4.2.3"
-        // {
-          dependencies = [
-            sources."emoji-regex-8.0.0"
-            sources."strip-ansi-6.0.1"
-          ];
-        }
-      )
-      (
-        sources."strip-ansi-7.1.0"
-        // {
-          dependencies = [
-            sources."ansi-regex-6.1.0"
-          ];
-        }
-      )
-      sources."strip-ansi-cjs-6.0.1"
-      sources."supports-color-7.2.0"
-      sources."universalify-2.0.1"
-      sources."which-2.0.2"
-      (
-        sources."wrap-ansi-8.1.0"
-        // {
-          dependencies = [
-            sources."ansi-styles-6.2.1"
-          ];
-        }
-      )
-      (
-        sources."wrap-ansi-cjs-7.0.0"
-        // {
-          dependencies = [
-            sources."emoji-regex-8.0.0"
-            sources."string-width-4.2.3"
-            sources."strip-ansi-6.0.1"
-          ];
-        }
-      )
-      sources."y18n-5.0.8"
-      (
-        sources."yargs-17.7.2"
-        // {
-          dependencies = [
-            sources."emoji-regex-8.0.0"
-            sources."string-width-4.2.3"
-            sources."strip-ansi-6.0.1"
-          ];
-        }
-      )
-      sources."yargs-parser-21.1.1"
-    ];
-    buildInputs = globalBuildInputs;
-    meta = {
-      description = "Verify examples in Elm doc-comments";
-      license = "BSD-3-Clause";
-    };
-    production = true;
-    bypassCache = true;
-    reconstructLock = true;
-  };
   elm-xref = nodeEnv.buildNodePackage {
     name = "elm-xref";
     packageName = "elm-xref";
