From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcl: only use `bashNonInteractive` where available
Date: Sun, 04 Oct 2026 15:32:52 +0000
Message-ID: <570196.patch.fb74e28e384e@nixpkgs.nixlore.dev>
In-Reply-To: <570196@nixpkgs.nixlore.dev>
References: <570196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570196/commits/fb74e28e384eca29a1234fd72cce4b21bf1fb84e
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bashNonInteractive` is not available on MinGW, so `tcl` could not be
cross-compiled for Windows. Leave it out on platforms where it is
unavailable.

This is a no-op for every platform that has `bashNonInteractive`.
---
 pkgs/development/interpreters/tcl/generic.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 9e0222089ffc..62627b8caa81 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -73,12 +73,11 @@ stdenv.mkDerivation (finalAttrs: {
     buildPackages.tcl
   ];
 
-  buildInputs = [
-    bashNonInteractive
-  ]
-  ++ lib.optionals (lib.versionAtLeast version "9.0") [
-    zlib
-  ];
+  buildInputs =
+    lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive
+    ++ lib.optionals (lib.versionAtLeast version "9.0") [
+      zlib
+    ];
 
   strictDeps = true;
 
