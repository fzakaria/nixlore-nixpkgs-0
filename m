From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keychain: 2.9.8 -> 3.0.4
Date: Mon, 27 Jul 2026 17:47:42 +0000
Message-ID: <546371.patch.aaf4d34488d9@nixpkgs.nixlore.dev>
In-Reply-To: <546371@nixpkgs.nixlore.dev>
References: <546371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546371/commits/aaf4d34488d91377d90764fb160957954ddb0df7
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielrobbins/keychain/compare/2.9.8...3.0.4
---
 doc/release-notes/rl-2611.section.md |  2 ++
 pkgs/by-name/ke/keychain/package.nix | 50 ++++++----------------------
 2 files changed, 12 insertions(+), 40 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ef71234f9466..d9361d13c600 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -58,6 +58,8 @@
 
 - `xsecurelock` no longer supports authentication via htaccess files (`~/.xsecurelock.pw`) or via the `pamtester` program by default. Only the recommended PAM module is supported unless rebuilt with `withHtaccess` or `withPamtester`.
 
+- `keychain` has been updated to 3.x.x, which is a major and breaking rewrite of the program, including its CLI arguments. See [v3](https://github.com/danielrobbins/keychain/releases/tag/3.0.0) release notes for details and migration.
+
 - `python3Packages.django-health-check` has been updated to major version 4. See its [migration guide](https://codingjoe.dev/django-health-check/migrate-to-v4/) and [changelog](https://github.com/codingjoe/django-health-check/releases/tag/4.0.0) for breaking changes.
 
 - `jmtpfs` has been removed due to lack of maintenance and fuse3 support.
diff --git a/pkgs/by-name/ke/keychain/package.nix b/pkgs/by-name/ke/keychain/package.nix
index 70426df2dd03..1e31e7f9ba4e 100644
--- a/pkgs/by-name/ke/keychain/package.nix
+++ b/pkgs/by-name/ke/keychain/package.nix
@@ -1,55 +1,25 @@
 {
   lib,
-  stdenv,
+  python3Packages,
   fetchFromGitHub,
-  installShellFiles,
-  makeWrapper,
-  coreutils,
-  openssh,
-  gnupg,
-  perl,
-  procps,
-  gnugrep,
-  gawk,
-  findutils,
-  gnused,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "keychain";
-  version = "2.9.8";
+  version = "3.0.4";
+
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danielrobbins";
     repo = "keychain";
-    rev = finalAttrs.version;
-    sha256 = "sha256-xk3ooFhBkgv93Po5oC4TZRmMhJJXDv7yekoE102FQd8=";
+    tag = finalAttrs.version;
+    hash = "sha256-1cIrbMj+Y94PuDapZVk2buVolAKisaQghWdyPD5xCMQ=";
   };
 
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
+  build-system = with python3Packages; [
+    setuptools
   ];
-  buildInputs = [ perl ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp keychain $out/bin/keychain
-    installManPage keychain.1
-    wrapProgram $out/bin/keychain \
-      --prefix PATH ":" "${
-        lib.makeBinPath [
-          coreutils
-          findutils
-          gawk
-          gnupg
-          gnugrep
-          gnused
-          openssh
-          procps
-        ]
-      }"
-  '';
 
   meta = {
     description = "Manage SSH and GPG keys in a convenient and secure manner";
@@ -66,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
       process, allowing your scripts to take advantage of key-based logins.
     '';
     homepage = "https://kernel-seeds.org/projects/keychain/";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ sigma ];
     mainProgram = "keychain";
