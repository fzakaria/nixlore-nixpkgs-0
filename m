From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meli: 0.8.13 -> 0.9
Date: Mon, 02 Nov 2026 13:03:23 +0000
Message-ID: <582224.patch.8c3928687153@nixpkgs.nixlore.dev>
In-Reply-To: <582224@nixpkgs.nixlore.dev>
References: <582224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582224/commits/8c39286871535ff9c2d1f3e3b84506f65204ef9e
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

big release.
- added shellcompletion
- get rid of gnunum4 to include other files
---
 pkgs/by-name/me/meli/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/me/meli/package.nix b/pkgs/by-name/me/meli/package.nix
index 633ffb9d93fb..7a9bfc91a060 100644
--- a/pkgs/by-name/me/meli/package.nix
+++ b/pkgs/by-name/me/meli/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
 
   # native build inputs
+  capnproto,
   pkg-config,
   installShellFiles,
   makeWrapper,
@@ -17,10 +18,10 @@
   openssl,
   dbus,
   sqlite,
+  nettle,
 
   # runtime deps
   gpgme,
-  gnum4,
 
   withNotmuch ? true,
   notmuch,
@@ -28,7 +29,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "meli";
-  version = "0.8.13";
+  version = "0.9.0";
 
   src = fetchzip {
     urls = [
@@ -36,19 +37,21 @@ rustPlatform.buildRustPackage rec {
       "https://codeberg.org/meli/meli/archive/v${version}.tar.gz"
       "https://github.com/meli/meli/archive/refs/tags/v${version}.tar.gz"
     ];
-    hash = "sha256-uyhxNEKoRKrqvU76SuTKl1wlwOdHIxMFLXB5LwsdvQE=";
+    hash = "sha256-e8KY0t54wWcC2MlWJQkutx1roGj3trgdUSgo/im2TtQ=";
   };
 
-  cargoHash = "sha256-wDj4g5Cjm6zedjCmpc/A40peHO951lLuEQGsn+i3eT0=";
+  cargoHash = "sha256-qBthm+tFSlzASzCZHlIM8SA9h3wIcWIcL1hif2aHufo=";
 
   # Needed to get openssl-sys to use pkg-config
   env.OPENSSL_NO_VENDOR = 1;
 
   nativeBuildInputs = [
+    capnproto
     pkg-config
     installShellFiles
     makeWrapper
     mandoc
+    rustPlatform.bindgenHook
     (rustfmt.override { asNightly = true; })
   ];
 
@@ -56,11 +59,11 @@ rustPlatform.buildRustPackage rec {
     openssl
     dbus
     sqlite
+    nettle
   ];
 
   nativeCheckInputs = [
     file
-    gnum4
     writableTmpDirAsHomeHook
   ];
 
@@ -68,10 +71,12 @@ rustPlatform.buildRustPackage rec {
     installManPage meli/docs/*.{1,5,7}
 
     wrapProgram $out/bin/meli \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath ([ gpgme ] ++ lib.optional withNotmuch notmuch)
-      } \
-      --prefix PATH : ${lib.makeBinPath [ gnum4 ]}
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ gpgme ] ++ lib.optional withNotmuch notmuch)}
+
+    installShellCompletion --cmd meli \
+      --bash <($out/bin/meli completions bash) \
+      --fish <($out/bin/meli completions fish) \
+      --zsh <($out/bin/meli completions zsh)
   '';
 
   checkFlags = [
