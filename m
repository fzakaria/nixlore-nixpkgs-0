From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] portmod: add darwin support
Date: Tue, 01 Dec 2026 23:42:15 +0000
Message-ID: <596342.patch.9ebfaf1f4c83@nixpkgs.nixlore.dev>
In-Reply-To: <596342@nixpkgs.nixlore.dev>
References: <596342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596342/commits/9ebfaf1f4c8321976a5200a23ddc98b344282348
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/portmod/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
index 9363d363f5cf..85bab29f1af7 100644
--- a/pkgs/by-name/po/portmod/package.nix
+++ b/pkgs/by-name/po/portmod/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   python3Packages,
   rustPlatform,
+  stdenv,
   tes3cmd,
   tr-patcher,
   zstd,
@@ -37,18 +38,21 @@ let
 
     buildInputs = [ zstd ];
 
+    # PyO3 extension modules resolve Python symbols at load time
+    env.RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";
+
     doCheck = false;
   };
 
   bin-programs = [
-    bubblewrap
     git
     python3Packages.virtualenv
     tr-patcher
     tes3cmd
     imagemagick
     openmw
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ];
 
 in
 python3Packages.buildPythonApplication {
@@ -97,11 +101,19 @@ python3Packages.buildPythonApplication {
     ]
     ++ bin-programs;
 
+  # The tests run portmod's sandbox (sandbox-exec on darwin), which cannot run inside the Nix build sandbox there
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   preCheck = ''
-    cp ${portmod-rust}/lib/libportmod.so portmodlib/portmod.so
+    cp ${portmod-rust}/lib/libportmod${stdenv.hostPlatform.extensions.sharedLibrary} portmodlib/portmod.so
     export HOME=$(mktemp -d)
   '';
 
+  pythonImportsCheck = [
+    "portmod"
+    "portmodlib.portmod"
+  ];
+
   # some test require network access
   disabledTests = [
     "test_masters_esp"
@@ -119,7 +131,7 @@ python3Packages.buildPythonApplication {
 
   # for some reason, installPhase doesn't copy the compiled binary
   postInstall = ''
-    cp ${portmod-rust}/lib/libportmod.so $out/${python3Packages.python.sitePackages}/portmodlib/portmod.so
+    cp ${portmod-rust}/lib/libportmod${stdenv.hostPlatform.extensions.sharedLibrary} $out/${python3Packages.python.sitePackages}/portmodlib/portmod.so
 
     makeWrapperArgs+=("--prefix" "GIT_SSL_CAINFO" ":" "${cacert}/etc/ssl/certs/ca-bundle.crt" \
       "--prefix" "PATH" ":" "${lib.makeBinPath bin-programs}")
