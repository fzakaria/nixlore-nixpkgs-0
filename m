From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aalib: Allow shared library creation on POWER Linux
Date: Tue, 13 Jan 2026 22:25:18 +0000
Message-ID: <479843.patch.d3a8631701e2@nixpkgs.nixlore.dev>
In-Reply-To: <479843@nixpkgs.nixlore.dev>
References: <479843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479843/commits/d3a8631701e2157787d5644542711bcf0060f349
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we support MkLinux :)
---
 pkgs/by-name/aa/aalib/package.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index fb602b2ee596..d8ad50c8275e 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -32,15 +32,24 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ ./darwin.patch ];
 
   # The fuloong2f is not supported by aalib still
-  preConfigure = ''
+  preConfigure =
     # The configure script does the correct thing when 'system' is already set
     # Export it explicitly in case __structuredAttrs is true.
-    export system
-    appendToVar configureFlags \
-      "--bindir=$bin/bin" \
-      "--includedir=$dev/include" \
-      "--libdir=$out/lib"
-  '';
+    ''
+      export system
+      appendToVar configureFlags \
+        "--bindir=$bin/bin" \
+        "--includedir=$dev/include" \
+        "--libdir=$out/lib"
+    ''
+    # There is a check for linux-gnu on POWER that disables shared library creation if /lib/ld.so.1 doesn't exists
+    # (which it never does for us), because it assumes that it is then running on / targeting MkLinux, which supposedly
+    # didn't support shared libraries.
+    # MkLinux is discontinued, regular Linux supports POWER now. Delete the case and allow shared libraries to be made.
+    + ''
+      substituteInPlace ltconfig \
+        --replace-fail 'powerpc*) dynamic_linker=no ;;' ""
+    '';
 
   buildInputs = [ ncurses ];
 
