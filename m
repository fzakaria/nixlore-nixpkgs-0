From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] abella: make compatible with OCaml 5.5
Date: Thu, 20 Aug 2026 06:39:29 +0000
Message-ID: <554609.patch.8b34a1b0b8db@nixpkgs.nixlore.dev>
In-Reply-To: <554609@nixpkgs.nixlore.dev>
References: <554609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554609/commits/8b34a1b0b8dbee9bcb2674d8136c6c0e94b3fdaf
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abella/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ab/abella/package.nix b/pkgs/by-name/ab/abella/package.nix
index 5902450717b6..bdb2fb80a492 100644
--- a/pkgs/by-name/ab/abella/package.nix
+++ b/pkgs/by-name/ab/abella/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   rsync,
   ocamlPackages,
   dune,
@@ -16,6 +17,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-80b/RUpE3KRY0Qu8eeTxAbk6mwGG6jVTPOP0qFjyj2M=";
   };
 
+  patches = [
+    # Compatibility with OCaml 5.5
+    (fetchpatch {
+      url = "https://github.com/abella-prover/abella/commit/85dd329c03bf8866975ca0ea7278553d64f8d17f.patch";
+      includes = [ "src/*.ml" ];
+      hash = "sha256-adS2QGwqhLjiZo/Q4KUbpJVp8D/eNy/Ux17/nY3XMh4=";
+    })
+  ];
+
   strictDeps = true;
   __structuredAttrs = true;
 
