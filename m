From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] plik{,d}: move to pkgs/by-name
Date: Mon, 02 Feb 2026 04:54:07 +0000
Message-ID: <486162.patch.126c3f763c1f@nixpkgs.nixlore.dev>
In-Reply-To: <486162@nixpkgs.nixlore.dev>
References: <486162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486162/commits/126c3f763c1f9d281e936dc4076286175b5e67ea
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/pl/plik/package.nix  | 32 ++++++++++++++++
 pkgs/by-name/pl/plikd/package.nix | 63 +++++++++++++++++++++++++++++++
 pkgs/servers/plik/plik.nix        | 32 ----------------
 pkgs/servers/plik/plikd.nix       | 63 -------------------------------
 pkgs/top-level/all-packages.nix   |  3 --
 5 files changed, 95 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/pl/plik/package.nix
 create mode 100644 pkgs/by-name/pl/plikd/package.nix
 delete mode 100644 pkgs/servers/plik/plik.nix
 delete mode 100644 pkgs/servers/plik/plikd.nix

diff --git a/pkgs/by-name/pl/plik/package.nix b/pkgs/by-name/pl/plik/package.nix
new file mode 100644
index 000000000000..631bdb6b422b
--- /dev/null
+++ b/pkgs/by-name/pl/plik/package.nix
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
diff --git a/pkgs/by-name/pl/plikd/package.nix b/pkgs/by-name/pl/plikd/package.nix
new file mode 100644
index 000000000000..0e34e021a73d
--- /dev/null
+++ b/pkgs/by-name/pl/plikd/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchurl,
+  nixosTests,
+  makeWrapper,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "plikd";
+  version = "1.3.8";
+
+  src = fetchFromGitHub {
+    owner = "root-gg";
+    repo = "plik";
+    rev = finalAttrs.version;
+    hash = "sha256-WCtfkzlZnyzZDwNDBrW06bUbLYTL2C704Y7aXbiVi5c=";
+  };
+
+  # TODO build webapp from source (how to hanndle npm and bower deps?)
+  src-webapp = fetchurl {
+    url = "https://github.com/root-gg/plik/releases/download/${finalAttrs.version}/plik-${finalAttrs.version}-linux-amd64.tar.gz";
+    hash = "sha256-taUFXZJeUHYjjhrVlLgKYPxNn6W5o8uoEVcu+f5flCA=";
+  };
+
+  subPackages = [ "server" ];
+
+  vendorHash = null;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postPatch = ''
+    substituteInPlace server/common/version.go \
+      --replace '"0.0.0"' '"${finalAttrs.version}"'
+  '';
+
+  postInstall = ''
+    # install the webapp
+    mkdir -p $out/libexec/plikd/{bin,webapp} $out/bin
+    tar xf ${finalAttrs.src-webapp} plik-${finalAttrs.version}-linux-amd64/webapp/dist/
+    mv plik-*/webapp/dist $out/libexec/plikd/webapp
+
+    # move and wrap the server binary
+    mv $out/bin/server $out/libexec/plikd/bin/plikd
+    makeWrapper $out/libexec/plikd/bin/plikd $out/bin/plikd \
+      --chdir "$out/libexec/plikd/bin"
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) plikd;
+  };
+
+  meta = {
+    description = "Scalable & friendly temporary file upload system";
+    homepage = "https://plik.root.gg/";
+    license = lib.licenses.mit;
+    mainProgram = "plikd";
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/servers/plik/plik.nix b/pkgs/servers/plik/plik.nix
deleted file mode 100644
index 631bdb6b422b..000000000000
--- a/pkgs/servers/plik/plik.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  buildGoModule,
-  plikd,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "plik";
-  inherit (plikd)
-    version
-    src
-    postPatch
-    passthru
-    ;
-
-  subPackages = [ "client" ];
-
-  vendorHash = null;
-
-  postInstall = ''
-    mv $out/bin/client $out/bin/plik
-  '';
-
-  meta = {
-    inherit (plikd.meta)
-      description
-      homepage
-      license
-      maintainers
-      ;
-    mainProgram = "plik";
-  };
-})
diff --git a/pkgs/servers/plik/plikd.nix b/pkgs/servers/plik/plikd.nix
deleted file mode 100644
index 0e34e021a73d..000000000000
--- a/pkgs/servers/plik/plikd.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  fetchurl,
-  nixosTests,
-  makeWrapper,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "plikd";
-  version = "1.3.8";
-
-  src = fetchFromGitHub {
-    owner = "root-gg";
-    repo = "plik";
-    rev = finalAttrs.version;
-    hash = "sha256-WCtfkzlZnyzZDwNDBrW06bUbLYTL2C704Y7aXbiVi5c=";
-  };
-
-  # TODO build webapp from source (how to hanndle npm and bower deps?)
-  src-webapp = fetchurl {
-    url = "https://github.com/root-gg/plik/releases/download/${finalAttrs.version}/plik-${finalAttrs.version}-linux-amd64.tar.gz";
-    hash = "sha256-taUFXZJeUHYjjhrVlLgKYPxNn6W5o8uoEVcu+f5flCA=";
-  };
-
-  subPackages = [ "server" ];
-
-  vendorHash = null;
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  postPatch = ''
-    substituteInPlace server/common/version.go \
-      --replace '"0.0.0"' '"${finalAttrs.version}"'
-  '';
-
-  postInstall = ''
-    # install the webapp
-    mkdir -p $out/libexec/plikd/{bin,webapp} $out/bin
-    tar xf ${finalAttrs.src-webapp} plik-${finalAttrs.version}-linux-amd64/webapp/dist/
-    mv plik-*/webapp/dist $out/libexec/plikd/webapp
-
-    # move and wrap the server binary
-    mv $out/bin/server $out/libexec/plikd/bin/plikd
-    makeWrapper $out/libexec/plikd/bin/plikd $out/bin/plikd \
-      --chdir "$out/libexec/plikd/bin"
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) plikd;
-  };
-
-  meta = {
-    description = "Scalable & friendly temporary file upload system";
-    homepage = "https://plik.root.gg/";
-    license = lib.licenses.mit;
-    mainProgram = "plikd";
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52de12d9268f..ff025551cb91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3390,9 +3390,6 @@ with pkgs;
   playwright-driver = (callPackage ../development/web/playwright/driver.nix { }).playwright-core;
   playwright-test = (callPackage ../development/web/playwright/driver.nix { }).playwright-test;
 
-  plik = callPackage ../servers/plik/plik.nix { };
-  plikd = callPackage ../servers/plik/plikd.nix { };
-
   plex = callPackage ../servers/plex { };
 
   plexRaw = callPackage ../servers/plex/raw.nix { };
