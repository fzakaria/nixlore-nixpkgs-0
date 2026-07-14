From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanoarrow: fix build with c++20
Date: Tue, 14 Jul 2026 14:46:54 +0000
Message-ID: <541822.patch.d3c939d0feca@nixpkgs.nixlore.dev>
In-Reply-To: <541822@nixpkgs.nixlore.dev>
References: <541822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541822/commits/d3c939d0feca66755d86ed5060a3515905041497
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Doron Behar <doron.behar@gmail.com>
---
 pkgs/by-name/na/nanoarrow/cpp20-arrow-cpp-fix.diff | 13 +++++++++++++
 pkgs/by-name/na/nanoarrow/package.nix              |  6 ++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/na/nanoarrow/cpp20-arrow-cpp-fix.diff

diff --git a/pkgs/by-name/na/nanoarrow/cpp20-arrow-cpp-fix.diff b/pkgs/by-name/na/nanoarrow/cpp20-arrow-cpp-fix.diff
new file mode 100644
index 000000000000..ee8d2dcfa412
--- /dev/null
+++ b/pkgs/by-name/na/nanoarrow/cpp20-arrow-cpp-fix.diff
@@ -0,0 +1,13 @@
+diff --git i/meson.build w/meson.build
+index 5c3032d..5ec2e56 100644
+--- i/meson.build
++++ w/meson.build
+@@ -22,7 +22,7 @@ project(
+     version: '0.8.0',
+     license: 'Apache-2.0',
+     meson_version: '>=0.58.0',
+-    default_options: ['c_std=c99', 'warning_level=2', 'cpp_std=c++17'],
++    default_options: ['c_std=c99', 'warning_level=2', 'cpp_std=c++20'],
+ )
+ 
+ cc = meson.get_compiler('c')
diff --git a/pkgs/by-name/na/nanoarrow/package.nix b/pkgs/by-name/na/nanoarrow/package.nix
index 07b48bdb0dbf..862f2ce0bff3 100644
--- a/pkgs/by-name/na/nanoarrow/package.nix
+++ b/pkgs/by-name/na/nanoarrow/package.nix
@@ -30,6 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "apache-arrow-nanoarrow-${finalAttrs.version}";
     hash = "sha256-1iLbT1eeyZaoB75uYTgg4qns+C7b4DErqMwJ9nQPRls=";
   };
+  patches = [
+    # Fixes an issue between our `arrow-cpp` and this version of `nanoarrow`.
+    # Not applicable for upstreaming so it seems. See discussion:
+    # https://github.com/apache/arrow-nanoarrow/issues/902
+    ./cpp20-arrow-cpp-fix.diff
+  ];
 
   nativeBuildInputs = [
     meson
