From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ksh: drop
Date: Sun, 19 Oct 2025 04:23:00 +0000
Message-ID: <453420.patch.a3041dfe67a6@nixpkgs.nixlore.dev>
In-Reply-To: <453420@nixpkgs.nixlore.dev>
References: <453420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453420/commits/a3041dfe67a69d86eb78cf568c2ea54057ce5df4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patch-rc-path-hooks/test/default.nix      | 37 ------------
 pkgs/by-name/bm/bmake/package.nix             |  4 --
 pkgs/by-name/cd/cdesktopenv/package.nix       |  2 -
 pkgs/by-name/ge/getoptions/package.nix        |  2 -
 pkgs/by-name/ks/ksh/package.nix               | 59 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 6 files changed, 1 insertion(+), 104 deletions(-)
 delete mode 100644 pkgs/by-name/ks/ksh/package.nix

diff --git a/pkgs/build-support/setup-hooks/patch-rc-path-hooks/test/default.nix b/pkgs/build-support/setup-hooks/patch-rc-path-hooks/test/default.nix
index 8479e2c9bbcb..7681b229045f 100644
--- a/pkgs/build-support/setup-hooks/patch-rc-path-hooks/test/default.nix
+++ b/pkgs/build-support/setup-hooks/patch-rc-path-hooks/test/default.nix
@@ -7,7 +7,6 @@
       runCommandLocal,
       bash,
       hello,
-      ksh,
       patchRcPathBash,
       shellcheck,
       zsh,
@@ -16,7 +15,6 @@
       {
         nativeBuildInputs = [
           bash
-          ksh
           patchRcPathBash
           shellcheck
           zsh
@@ -34,7 +32,6 @@
 
         echo "Running shellcheck against ${./test-sourcing-bash}"
         shellcheck -s bash --exclude SC1090 ${./test-sourcing-bash}
-        shellcheck -s ksh --exclude SC1090 ${./test-sourcing-bash}
 
 
         # Test patching a blank file
@@ -47,14 +44,10 @@
 
         echo "Running shellcheck against blank_patched.bash"
         shellcheck -s bash blank_patched.bash
-        shellcheck -s ksh blank_patched.bash
 
         echo "Testing in Bash if blank.bash and blank_patched.bash modifies PATH the same way"
         bash ${./test-sourcing-bash} ./blank.bash ./blank_patched.bash
 
-        echo "Testing in Ksh if blank.bash and blank_patched.bash modifies PATH the same way"
-        ksh ${./test-sourcing-bash} "$PWD/blank.bash" "$PWD/blank_patched.bash"
-
         echo "Testing in Zsh if blank.bash and blank_patched.bash modifies PATH the same way"
         zsh ${./test-sourcing-bash} ./blank.bash ./blank_patched.bash
 
@@ -73,9 +66,6 @@
         echo "Testing in Bash if silent_hello_patched.bash get sourced without error"
         bash -eu -o pipefail -c ". ./silent_hello_patched.bash"
 
-        echo "Testing in Ksh if silent_hello_patched.bash get sourced without error"
-        ksh -eu -o pipefail -c ". ./silent_hello_patched.bash"
-
         echo "Testing in Zsh if silent_hello_patched.bash get sourced without error"
         zsh -eu -o pipefail -c ". ./silent_hello_patched.bash"
 
@@ -84,8 +74,6 @@
 
         echo "Running shellcheck against sample_source.bash"
         shellcheck -s bash ${./sample_source.bash}
-        shellcheck -s ksh ${./sample_source.bash}
-
 
         # Test patching the sample source
 
@@ -101,9 +89,6 @@
         echo "Testing in Bash if sample_source.bash and sample_source_patched.bash modifies PATH the same way"
         bash ${./test-sourcing-bash} ${./sample_source.bash} ./sample_source_patched.bash
 
-        echo "Testing in Ksh if sample_source.bash and sample_source_patched.bash modifies PATH the same way"
-        ksh ${./test-sourcing-bash} ${./sample_source.bash} "$PWD/sample_source_patched.bash"
-
         echo "Testing in Zsh if sample_source.bash and sample_source_patched.bash modifies PATH the same way"
         zsh ${./test-sourcing-bash} ${./sample_source.bash} ./sample_source_patched.bash
 
@@ -115,14 +100,10 @@
 
         echo "Running shellcheck against sample_source_patched.bash"
         shellcheck -s bash sample_source_patched.bash
-        shellcheck -s ksh sample_source_patched.bash
 
         echo "Testing in Bash if sample_source.bash and sample_source_patched.bash modifies PATH the same way"
         bash ${./test-sourcing-bash} ${./sample_source.bash} ./sample_source_patched.bash
 
-        echo "Testing in Ksh if sample_source.bash and sample_source_patched.bash modifies PATH the same way"
-        ksh ${./test-sourcing-bash} ${./sample_source.bash} "$PWD/sample_source_patched.bash"
-
         echo "Testing in Zsh if sample_source.bash and sample_source_patched.bash modifies PATH the same way"
         zsh ${./test-sourcing-bash} ${./sample_source.bash} ./sample_source_patched.bash
 
@@ -299,7 +280,6 @@
       dash,
       gnused,
       hello,
-      ksh,
       patchRcPathPosix,
       shellcheck,
     }:
@@ -308,7 +288,6 @@
         nativeBuildInputs = [
           bash
           dash
-          ksh
           patchRcPathPosix
           shellcheck
         ];
@@ -346,10 +325,6 @@
         echo "Testing in Dash if blank.sh and blank_patched.sh modifies PATH the same way"
         dash ${./test-sourcing-posix} ./blank.sh ./blank_patched.sh
 
-        echo "Testing in Ksh if ./blank.sh and ./blank_patched.sh modifies PATH the same way"
-        ksh ${./test-sourcing-posix} "$PWD/blank.sh" "$PWD/blank_patched.sh"
-
-
         # Test patching silent_hello file
 
         echo "hello > /dev/null" > silent_hello.sh
@@ -368,10 +343,6 @@
         echo "Testing in Dash if silent_hello_patched.sh get sourced without error"
         dash -eu -c ". ./silent_hello_patched.sh"
 
-        echo "Testing in Ksh if silent_hello_patched.sh get sourced without error"
-        ksh -eu -c ". $PWD/silent_hello_patched.sh"
-
-
         # Generate the sample source "$PWD/delta:$PWD/foxtrot" "$PWD/delta:$PWD/foxtrot"
 
         substitute ${./sample_source.sh.in} sample_source.sh --replace @sed@ ${gnused}/bin/sed
@@ -402,10 +373,6 @@
         echo "Testing in Dash if sample_source.sh and sample_source_patched.sh modifies PATH the same way"
         dash ${./test-sourcing-posix} "./sample_source.sh" "./sample_source_patched.sh"
 
-        echo "Testing in Ksh if sample_source.sh and sample_source_patched.sh modifies PATH the same way"
-        ksh ${./test-sourcing-posix} "$PWD/sample_source.sh" "$PWD/sample_source_patched.sh"
-
-
         # Test double-patching the sample source
 
         echo "Patching again sample_source_patched.sh"
@@ -421,10 +388,6 @@
         echo "Testing in Dash if sample_source.sh and sample_source_patched.sh modifies PATH the same way"
         dash ${./test-sourcing-posix} "./sample_source.sh" "./sample_source_patched.sh"
 
-        echo "Testing in Ksh if sample_source.sh and sample_source_patched.sh modifies PATH the same way"
-        ksh ${./test-sourcing-posix} "$PWD/sample_source.sh" "$PWD/sample_source_patched.sh"
-
-
         # Create a dummy output
         touch "$out"
       ''
diff --git a/pkgs/by-name/bm/bmake/package.nix b/pkgs/by-name/bm/bmake/package.nix
index ad3ed152731b..a762ea5eadda 100644
--- a/pkgs/by-name/bm/bmake/package.nix
+++ b/pkgs/by-name/bm/bmake/package.nix
@@ -3,7 +3,6 @@
   bc,
   fetchurl,
   getopt,
-  ksh,
   pkgsMusl ? { },
   stdenv,
   tzdata,
@@ -39,9 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     bc
     tzdata
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.libc != "musl") [
-    ksh
   ];
 
   # The generated makefile is a small wrapper for calling ./boot-strap with a
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index 55f2ad40ac74..ce4e59de36bb 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -4,7 +4,6 @@
   fetchurl,
   libX11,
   bison,
-  ksh,
   perl,
   libXinerama,
   libXt,
@@ -82,7 +81,6 @@ stdenv.mkDerivation rec {
     libXScrnSaver
     tcl
     libXaw
-    ksh
     libxcrypt
     libXpm
   ];
diff --git a/pkgs/by-name/ge/getoptions/package.nix b/pkgs/by-name/ge/getoptions/package.nix
index d70a457a4af8..aa20b7e1087d 100644
--- a/pkgs/by-name/ge/getoptions/package.nix
+++ b/pkgs/by-name/ge/getoptions/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   shellspec,
   busybox-sandbox-shell,
-  ksh,
   mksh,
   yash,
   zsh,
@@ -27,7 +26,6 @@ stdenvNoCC.mkDerivation rec {
 
   nativeCheckInputs = [
     shellspec
-    ksh
     mksh
     yash
     zsh
diff --git a/pkgs/by-name/ks/ksh/package.nix b/pkgs/by-name/ks/ksh/package.nix
deleted file mode 100644
index 86f06ae20266..000000000000
--- a/pkgs/by-name/ks/ksh/package.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  meson,
-  ninja,
-  fetchFromGitHub,
-  which,
-  python3,
-  fetchpatch,
-  libiconv,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ksh";
-  version = "2020.0.0";
-
-  src = fetchFromGitHub {
-    owner = "att";
-    repo = "ast";
-    sha256 = "0cdxz0nhpq03gb9rd76fn0x1yzs2c8q289b7vcxnzlsrz1imz65j";
-    tag = finalAttrs.version;
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/att/ast/commit/11983a71f5e29df578b7e2184400728b4e3f451d.patch";
-      sha256 = "1n9558c4v2qpgpjb1vafs29n3qn3z0770wr1ayc0xjf5z5j4g3kv";
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    which
-    python3
-  ];
-
-  buildInputs = [ libiconv ];
-
-  strictDeps = true;
-
-  meta = {
-    description = "KornShell Command And Programming Language";
-    longDescription = ''
-      The KornShell language was designed and developed by David G. Korn at
-      AT&T Bell Laboratories. It is an interactive command language that
-      provides access to the UNIX system and to many other systems, on the
-      many different computers and workstations on which it is implemented.
-    '';
-    homepage = "https://github.com/att/ast";
-    license = lib.licenses.cpl10;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-    platforms = lib.platforms.all;
-  };
-
-  passthru = {
-    shellPath = "/bin/ksh";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 80e065ff16a2..1efd7257ddb8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1318,6 +1318,7 @@ mapAliases {
   krun = throw "'krun' has been renamed to/replaced by 'muvm'"; # Added 2025-05-01
   krunner-pass = throw "'krunner-pass' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
   krunner-translator = throw "'krunner-translator' has been removed, as it only works on Plasma 5"; # Added 2025-08-30
+  ksh = throw "'ksh' has been removed, as upstream was archived"; # Added 2025-10-19
   kubei = kubeclarity; # Added 2023-05-20
   kubo-migrator-all-fs-repo-migrations = kubo-fs-repo-migrations; # Added 2024-09-24
 
