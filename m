From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl: fix static builds
Date: Fri, 23 Jan 2026 08:22:34 +0000
Message-ID: <482960.patch.e614b1361593@nixpkgs.nixlore.dev>
In-Reply-To: <482960@nixpkgs.nixlore.dev>
References: <482960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482960/commits/e614b136159320ea60150ed7ee57b1641b735e5d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing handling of static builds in this expression was
insufficient for x86_64, where we can't even build shared libraries in
a static environment.  Avoid building such libraries, like we do for
other packages.

(cherry picked from commit 9b6e99f463039d115a29d4415c203bd83c5726a7)
---
 pkgs/development/interpreters/tcl/generic.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 7ecc8250b9c2..9f2e781124e5 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -90,6 +90,18 @@ let
       ]
       ++ lib.optional stdenv.hostPlatform.is64bit "--enable-64bit";
 
+    buildFlags = lib.optionals stdenv.hostPlatform.isStatic [
+      # Don't use the default Make target for static,
+      # since it builds shared libraries for bundled packages.
+      "binaries"
+      "libraries"
+      "doc"
+    ];
+
+    makeFlags = lib.optionals stdenv.hostPlatform.isStatic [
+      "INSTALL_PACKAGE_TARGETS="
+    ];
+
     enableParallelBuilding = true;
 
     postInstall =
