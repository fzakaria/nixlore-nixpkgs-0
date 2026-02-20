From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basu: fix build for FreeBSD
Date: Fri, 20 Feb 2026 15:32:04 +0000
Message-ID: <492499.patch.575f11cc71aa@nixpkgs.nixlore.dev>
In-Reply-To: <492499@nixpkgs.nixlore.dev>
References: <492499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492499/commits/575f11cc71aad181e24a80f955ba71a40fcfa4a7
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basu/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/basu/package.nix b/pkgs/by-name/ba/basu/package.nix
index d78f0a98730c..bbc9d3e91231 100644
--- a/pkgs/by-name/ba/basu/package.nix
+++ b/pkgs/by-name/ba/basu/package.nix
@@ -29,9 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     "lib"
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     audit
-    gperf
     libcap
   ];
 
@@ -41,8 +40,18 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     python3
     getent
+    gperf
+  ];
+
+  mesonFlags = lib.optionals (!stdenv.hostPlatform.isLinux) [
+    "-Daudit=disabled"
+    "-Dlibcap=disabled"
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.useLLVM {
+    NIX_LDFLAGS = "--undefined-version";
+  };
+
   preConfigure = ''
     pushd src/basic
     patchShebangs \
@@ -56,6 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "basuctl";
     license = lib.licenses.lgpl21Only;
     maintainers = [ ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
   };
 })
