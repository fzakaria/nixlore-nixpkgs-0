From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dart.flutter-secure-storage: ensure libsecret deps are propagated
Date: Mon, 19 Oct 2026 12:44:57 +0000
Message-ID: <575985.patch.a8926e7db5e5@nixpkgs.nixlore.dev>
In-Reply-To: <575985@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985/commits/a8926e7db5e50f1354c07f8d74cc93bc6ce8b84e
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mh/mhabit/package.nix                 |  7 -------
 .../flutter-secure-storage-linux/default.nix       | 14 ++++++++++++++
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mh/mhabit/package.nix b/pkgs/by-name/mh/mhabit/package.nix
index b3a821876e7f..636bdb98eb2f 100644
--- a/pkgs/by-name/mh/mhabit/package.nix
+++ b/pkgs/by-name/mh/mhabit/package.nix
@@ -2,8 +2,6 @@
   lib,
   fetchFromGitHub,
   flutter341,
-  sqlite,
-  libsecret,
   _experimental-update-script-combinators,
   nix-update-script,
   runCommand,
@@ -29,11 +27,6 @@ flutter341.buildFlutterApplication {
 
   gitHashes = lib.importJSON ./git-hashes.json;
 
-  buildInputs = [
-    sqlite
-    libsecret
-  ];
-
   # https://github.com/juliansteenbakker/flutter_secure_storage/issues/965
   env.CXXFLAGS = toString [ "-Wno-deprecated-literal-operator" ];
 
diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
index d58226cbadcd..761a57b3c922 100644
--- a/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
@@ -1,5 +1,7 @@
 {
   stdenv,
+  libgcrypt,
+  libgpg-error,
   libsecret,
   jsoncpp,
 }:
@@ -14,6 +16,18 @@ stdenv.mkDerivation {
   propagatedBuildInputs = [
     libsecret
     jsoncpp
+
+    # hack: these are dependencies of libsecret and ideally shouldn't be here,
+    #       but they're currently required because the derivation that actually
+    #       needs the libsecret headers & cflags is the final flutter app, NOT
+    #       this pub package (because flutter compiles everything at the end instead
+    #       of having intermediate objects like the more traditional workflow
+    #       stdenv is built for). this means that, since libsecret's headers
+    #       depend on libgcrypt & libgpg-error, they _also_ need to be present
+    #       in the final derivation's inputs (and, if they had build inputs
+    #       themselves, we'd also need to add these here, etc. ad infinitum)
+    libgcrypt
+    libgpg-error
   ];
 
   installPhase = ''
