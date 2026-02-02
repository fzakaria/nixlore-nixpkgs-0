From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] plik{,d}: untangle derivation definitions
Date: Mon, 02 Feb 2026 04:54:05 +0000
Message-ID: <486162.patch.762d460330ed@nixpkgs.nixlore.dev>
In-Reply-To: <486162@nixpkgs.nixlore.dev>
References: <486162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486162/commits/762d460330edc31faf0a4825e772ef685f46ffdf
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/servers/plik/default.nix  |  9 +++--
 pkgs/servers/plik/plik.nix     | 32 +++++++++++++++
 pkgs/servers/plik/plikd.nix    | 42 +++++++++++++++++++
 pkgs/servers/plik/programs.nix | 74 ----------------------------------
 4 files changed, 79 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/servers/plik/plik.nix
 create mode 100644 pkgs/servers/plik/plikd.nix
 delete mode 100644 pkgs/servers/plik/programs.nix

diff --git a/pkgs/servers/plik/default.nix b/pkgs/servers/plik/default.nix
index dd0b0d7b446f..e09341865d06 100644
--- a/pkgs/servers/plik/default.nix
+++ b/pkgs/servers/plik/default.nix
@@ -9,7 +9,8 @@
 let
   version = "1.3.7";
 
-  programs = callPackage ./programs.nix { };
+  plikd-unwrapped = callPackage ./plikd.nix { };
+  plik = callPackage ./plik.nix { plikd = plikd-unwrapped; };
 
   webapp = fetchurl {
     url = "https://github.com/root-gg/plik/releases/download/${version}/plik-${version}-linux-amd64.tar.gz";
@@ -19,19 +20,19 @@ let
 in
 {
 
-  inherit (programs) plik plikd-unwrapped;
+  inherit plik plikd-unwrapped;
 
   plikd =
     runCommand "plikd-${version}"
       {
         nativeBuildInputs = [ makeWrapper ];
-        inherit (programs.plikd-unwrapped) passthru;
+        inherit (plikd-unwrapped) passthru;
       }
       ''
         mkdir -p $out/libexec/plikd/{bin,webapp} $out/bin
         tar xf ${webapp} plik-${version}-linux-amd64/webapp/dist/
         mv plik-*/webapp/dist $out/libexec/plikd/webapp
-        cp ${programs.plikd-unwrapped}/bin/plikd $out/libexec/plikd/bin/plikd
+        cp ${plikd-unwrapped}/bin/plikd $out/libexec/plikd/bin/plikd
         makeWrapper $out/libexec/plikd/bin/plikd $out/bin/plikd \
           --chdir "$out/libexec/plikd/bin"
       '';
diff --git a/pkgs/servers/plik/plik.nix b/pkgs/servers/plik/plik.nix
new file mode 100644
index 000000000000..631bdb6b422b
--- /dev/null
+++ b/pkgs/servers/plik/plik.nix
@@ -0,0 +1,32 @@
+{
+  buildGoModule,
+  plikd,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plik";
+  inherit (plikd)
+    version
+    src
+    postPatch
+    passthru
+    ;
+
+  subPackages = [ "client" ];
+
+  vendorHash = null;
+
+  postInstall = ''
+    mv $out/bin/client $out/bin/plik
+  '';
+
+  meta = {
+    inherit (plikd.meta)
+      description
+      homepage
+      license
+      maintainers
+      ;
+    mainProgram = "plik";
+  };
+})
diff --git a/pkgs/servers/plik/plikd.nix b/pkgs/servers/plik/plikd.nix
new file mode 100644
index 000000000000..a0e718aa7638
--- /dev/null
+++ b/pkgs/servers/plik/plikd.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "plikd-unwrapped";
+  version = "1.3.8";
+
+  src = fetchFromGitHub {
+    owner = "root-gg";
+    repo = "plik";
+    rev = version;
+    hash = "sha256-WCtfkzlZnyzZDwNDBrW06bUbLYTL2C704Y7aXbiVi5c=";
+  };
+
+  subPackages = [ "server" ];
+
+  vendorHash = null;
+
+  meta = {
+    homepage = "https://plik.root.gg/";
+    description = "Scalable & friendly temporary file upload system";
+    maintainers = [ ];
+    license = lib.licenses.mit;
+  };
+
+  postPatch = ''
+    substituteInPlace server/common/version.go \
+      --replace '"0.0.0"' '"${version}"'
+  '';
+
+  postFixup = ''
+    mv $out/bin/server $out/bin/plikd
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) plikd;
+  };
+}
diff --git a/pkgs/servers/plik/programs.nix b/pkgs/servers/plik/programs.nix
deleted file mode 100644
index 66dae265238d..000000000000
--- a/pkgs/servers/plik/programs.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeWrapper,
-  runCommand,
-  nixosTests,
-}:
-
-let
-  version = "1.3.8";
-
-  src = fetchFromGitHub {
-    owner = "root-gg";
-    repo = "plik";
-    rev = version;
-    hash = "sha256-WCtfkzlZnyzZDwNDBrW06bUbLYTL2C704Y7aXbiVi5c=";
-  };
-
-  vendorHash = null;
-
-  meta = {
-    homepage = "https://plik.root.gg/";
-    description = "Scalable & friendly temporary file upload system";
-    maintainers = [ ];
-    license = lib.licenses.mit;
-    mainProgram = "plik";
-  };
-
-  postPatch = ''
-    substituteInPlace server/common/version.go \
-      --replace '"0.0.0"' '"${version}"'
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) plikd;
-  };
-
-in
-{
-
-  plik = buildGoModule {
-    pname = "plik";
-    inherit
-      version
-      meta
-      src
-      vendorHash
-      postPatch
-      passthru
-      ;
-
-    subPackages = [ "client" ];
-    postInstall = ''
-      mv $out/bin/client $out/bin/plik
-    '';
-  };
-
-  plikd-unwrapped = buildGoModule {
-    pname = "plikd-unwrapped";
-    inherit
-      version
-      src
-      vendorHash
-      postPatch
-      passthru
-      ;
-
-    subPackages = [ "server" ];
-    postFixup = ''
-      mv $out/bin/server $out/bin/plikd
-    '';
-  };
-}
