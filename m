From: =?utf-8?q?Alexandru_Scvor=C8=9Bov?= <code@scvalex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-tuwunel: 1.4.1 -> 1.4.2
Date: Fri, 12 Sep 2025 11:34:53 +0000
Message-ID: <442343.patch.b2ad7e1ed1d8@nixpkgs.nixlore.dev>
In-Reply-To: <442343@nixpkgs.nixlore.dev>
References: <442343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442343/commits/b2ad7e1ed1d80ce664fc3b3f5d010abd9f6426d0
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-tuwunel/doctest-fix.patch | 13 -------------
 pkgs/by-name/ma/matrix-tuwunel/package.nix       | 10 +++-------
 2 files changed, 3 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/by-name/ma/matrix-tuwunel/doctest-fix.patch

diff --git a/pkgs/by-name/ma/matrix-tuwunel/doctest-fix.patch b/pkgs/by-name/ma/matrix-tuwunel/doctest-fix.patch
deleted file mode 100644
index 18c47bdde3e3..000000000000
--- a/pkgs/by-name/ma/matrix-tuwunel/doctest-fix.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git i/src/core/utils/debug.rs w/src/core/utils/debug.rs
-index 31163a54..859dd9a9 100644
---- i/src/core/utils/debug.rs
-+++ w/src/core/utils/debug.rs
-@@ -28,7 +28,7 @@ fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
- /// use tuwunel_core::utils::debug::slice_truncated;
- ///
- /// #[tracing::instrument(fields(foos = slice_truncated(foos, 42)))]
--/// fn bar(foos: &[&str]);
-+/// fn bar(foos: &[&str]) { }
- /// ```
- pub fn slice_truncated<T: fmt::Debug>(
- 	slice: &[T],
diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
index d997594e2435..b7fe6422f9c8 100644
--- a/pkgs/by-name/ma/matrix-tuwunel/package.nix
+++ b/pkgs/by-name/ma/matrix-tuwunel/package.nix
@@ -85,20 +85,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-tuwunel";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "matrix-construct";
     repo = "tuwunel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-41oQfqdsHjm3fBaG+y+Q7eru7LzSIwOc6K5A29Jmt2c=";
+    hash = "sha256-h7a8nbKZ6cK6SoAGwORc6+D+jJxQOut7y5KzHfBbqDE=";
   };
 
-  cargoHash = "sha256-bTLKsWsma+a4ZD5ujJJ0xYvk769umIsTNE21KUTJj0U=";
-
-  patches = [
-    ./doctest-fix.patch
-  ];
+  cargoHash = "sha256-RjoO5eiAXYhC8Tg5UNqCpBsFVN1I+0UhchslAmhm0Qo=";
 
   nativeBuildInputs = [
     pkg-config
