From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netcat-openbsd: refactor, enable checks
Date: Mon, 27 Jul 2026 22:56:05 +0000
Message-ID: <546469.patch.72ec428bfb8f@nixpkgs.nixlore.dev>
In-Reply-To: <546469@nixpkgs.nixlore.dev>
References: <546469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546469/commits/72ec428bfb8f64b6e971cef1481563204a3d781e
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcat-openbsd/package.nix | 68 +++++++++++++++++-----
 1 file changed, 54 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ne/netcat-openbsd/package.nix b/pkgs/by-name/ne/netcat-openbsd/package.nix
index 2d306570bdaa..d16a6a23aa3a 100644
--- a/pkgs/by-name/ne/netcat-openbsd/package.nix
+++ b/pkgs/by-name/ne/netcat-openbsd/package.nix
@@ -2,14 +2,21 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  quilt,
   pkg-config,
   libbsd,
   installShellFiles,
+  strace,
+  iproute2,
+  procps,
+  util-linux,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netcat-openbsd";
   version = "1.234-2";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
@@ -19,41 +26,74 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-kA9QzEI4nutQrKonHw+SxWYbuBLtn91edMAk8JBdAhU=";
   };
 
-  strictDeps = true;
+  postPatch = ''
+    QUILT_PATCHES=debian/patches quilt push -a
+  '';
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  doCheck = true;
+
   nativeBuildInputs = [
+    quilt
     pkg-config
     installShellFiles
   ];
-  buildInputs = [ libbsd ];
 
-  postPatch = ''
-    for file in $(cat debian/patches/series); do
-      patch -p1 < debian/patches/$file
-    done
-  '';
+  buildInputs = [
+    libbsd
+  ];
+
+  nativeCheckInputs = [
+    strace
+    iproute2
+    procps
+    util-linux
+  ];
 
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 -t $out/bin nc
+    installBin nc
     installManPage nc.1
 
     runHook postInstall
   '';
 
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/nc -h 2> /dev/null
+  checkPhase = ''
+    runHook preCheck
+
+    substituteInPlace debian/tests/client-server debian/checks/netcat \
+      --replace-fail 'PATH="/usr/bin:/bin"' ""
+    patchShebangs debian/tests/client-server debian/checks/netcat
+
+    # normally built by debian/rules
+    $CC -shared -o debian/checks/readpassphrase.so debian/checks/readpassphrase.c
+    $CC -o debian/checks/sun_path-size debian/checks/sun_path-size.c
+
+    # name resolution does not really exists in sandbox
+    rm debian/checks/07-name-resolution
+
+    debian/tests/client-server
+    debian/checks/netcat
+
+    runHook postCheck
   '';
 
   meta = {
     description = "TCP/IP swiss army knife. OpenBSD variant";
     homepage = "https://salsa.debian.org/debian/netcat-openbsd";
     maintainers = with lib.maintainers; [ artturin ];
-    license = lib.licenses.bsd3;
+    license = with lib.licenses; [
+      bsd2
+      bsd3
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "nc";
-    # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
-    broken = stdenv.hostPlatform.isDarwin;
+    # never built on aarch64-darwin since first introduction in nixpkgs
+    badPlatforms = lib.platforms.darwin;
   };
 })
