From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeromq: Fix cross-compilation
Date: Fri, 25 Jul 2025 10:39:51 +0000
Message-ID: <428281.patch.f1ca05eb9d0e@nixpkgs.nixlore.dev>
In-Reply-To: <428281@nixpkgs.nixlore.dev>
References: <428281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428281/commits/f1ca05eb9d0e2fa1e13912e24ea9d481e6520a79
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zeromq/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zeromq/package.nix b/pkgs/by-name/ze/zeromq/package.nix
index 845aef375bc5..918099c8b624 100644
--- a/pkgs/by-name/ze/zeromq/package.nix
+++ b/pkgs/by-name/ze/zeromq/package.nix
@@ -8,6 +8,7 @@
   asciidoc,
   xmlto,
   enableDrafts ? false,
+  fetchpatch,
   # for passthru.tests
   azmq,
   cppzmq,
@@ -25,10 +26,20 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "zeromq";
     repo = "libzmq";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-q2h5y0Asad+fGB9haO4Vg7a1ffO2JSb7czzlhmT3VmI=";
   };
 
+  # Use proper STREQUAL instead of EQUAL to compare strings
+  # See: https://github.com/zeromq/libzmq/pull/4711
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/zeromq/libzmq/pull/4711/commits/55bd6b3df06734730d3012c17bc26681e25b549d.patch";
+      hash = "sha256-/FVah+s7f1hWXv3MXkYfIiV1XAiMVDa0tmt4BQmSgmY=";
+      name = "cacheline_undefined.patch";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
