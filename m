From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zug: 0.1.1 -> 0.1.2
Date: Tue, 24 Mar 2026 11:38:50 +0000
Message-ID: <503013.patch.2b48f9699823@nixpkgs.nixlore.dev>
In-Reply-To: <503013@nixpkgs.nixlore.dev>
References: <503013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503013/commits/2b48f9699823c74125eadd294341de447178d9cd
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arximboldi/zug/compare/v0.1.1...v0.1.2
---
 pkgs/by-name/zu/zug/gcc15.patch | 15 ---------------
 pkgs/by-name/zu/zug/package.nix | 15 ++-------------
 2 files changed, 2 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/zu/zug/gcc15.patch

diff --git a/pkgs/by-name/zu/zug/gcc15.patch b/pkgs/by-name/zu/zug/gcc15.patch
deleted file mode 100644
index b0e44a4b7b1d..000000000000
--- a/pkgs/by-name/zu/zug/gcc15.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/zug/sequence.hpp b/zug/sequence.hpp
-index d7ac093..bffb771 100644
---- a/zug/sequence.hpp
-+++ b/zug/sequence.hpp
-@@ -76,8 +76,9 @@ struct sequence_data
- 
-     sequence_data& operator=(sequence_data&& other)
-     {
--        impl_ = std::move(other.impl);
-+        impl_ = std::move(other.impl_);
-         impl_.reductor.current(this);
-+        return *this;
-     }
- 
-     sequence_data& operator=(const sequence_data& other)
diff --git a/pkgs/by-name/zu/zug/package.nix b/pkgs/by-name/zu/zug/package.nix
index 2ffc1c446ec5..9c76aed52cb1 100644
--- a/pkgs/by-name/zu/zug/package.nix
+++ b/pkgs/by-name/zu/zug/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   boost,
   catch2,
@@ -10,25 +9,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zug";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "arximboldi";
     repo = "zug";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ti0EurhGQgWSXzSOlH9/Zsp6kQ/+qGjWbfHGTPpfehs=";
+    hash = "sha256-0HrvCpbVnxEvwvG4btXu0hRzdcHsGwM/HUWES/fmxrs=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/arximboldi/zug/commit/c8c74ada30d931e40636c13763b892f20d3ce1ae.patch";
-      hash = "sha256-0x+ScRnziBeyHWYJowcVb2zahkcK2qKrMVVk2twhtHA=";
-    })
-
-    # https://github.com/arximboldi/zug/issues/45
-    ./gcc15.patch
-  ];
-
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
