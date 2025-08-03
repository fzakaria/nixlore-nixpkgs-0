From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ld64: fix build with LLVM 21
Date: Sun, 03 Aug 2025 21:53:10 +0000
Message-ID: <430774.patch.e5a3365b4698@nixpkgs.nixlore.dev>
In-Reply-To: <430774@nixpkgs.nixlore.dev>
References: <430774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430774/commits/e5a3365b46980fe4b13d7640f490287a9e7af67d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(It still builds with LLVM 19.)
---
 pkgs/by-name/ld/ld64/package.nix                            | 2 ++
 .../0010-Add-vendored-libtapi-to-the-ld64-build.patch       | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
index 54355735828e..c6e5c7cff969 100644
--- a/pkgs/by-name/ld/ld64/package.nix
+++ b/pkgs/by-name/ld/ld64/package.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   libtapi,
   llvm,
+  libxml2,
   meson,
   ninja,
   openssl,
@@ -113,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     llvm
+    libxml2
     openssl
     xar
   ];
diff --git a/pkgs/by-name/ld/ld64/patches/0010-Add-vendored-libtapi-to-the-ld64-build.patch b/pkgs/by-name/ld/ld64/patches/0010-Add-vendored-libtapi-to-the-ld64-build.patch
index df3190da1bd7..d7876def7715 100644
--- a/pkgs/by-name/ld/ld64/patches/0010-Add-vendored-libtapi-to-the-ld64-build.patch
+++ b/pkgs/by-name/ld/ld64/patches/0010-Add-vendored-libtapi-to-the-ld64-build.patch
@@ -50,9 +50,9 @@ index 0000000..9cd1dcc
 +llvm_dep = dependency(
 +    'llvm',
 +    modules : [
-+        'Demangle',
-+        'TargetParser',
-+        'TextAPI',
++        'demangle',
++        'targetparser',
++        'textapi',
 +    ],
 +    static : true,
 +    version : '>=19.1'
