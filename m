From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] hockeypuck{,-web}: move to pkgs/by-name
Date: Thu, 22 Jan 2026 07:33:57 +0000
Message-ID: <482587.patch.cd91697cd34c@nixpkgs.nixlore.dev>
In-Reply-To: <482587@nixpkgs.nixlore.dev>
References: <482587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482587/commits/cd91697cd34ca7d731c8ede3a537fa62289c8414
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ho/hockeypuck-web/package.nix | 30 ++++++++++++++++++++
 pkgs/by-name/ho/hockeypuck/package.nix     | 31 ++++++++++++++++++++
 pkgs/servers/hockeypuck/server.nix         | 26 -----------------
 pkgs/servers/hockeypuck/sources.nix        | 16 -----------
 pkgs/servers/hockeypuck/web.nix            | 33 ----------------------
 pkgs/top-level/all-packages.nix            |  4 ---
 6 files changed, 61 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/ho/hockeypuck-web/package.nix
 create mode 100644 pkgs/by-name/ho/hockeypuck/package.nix
 delete mode 100644 pkgs/servers/hockeypuck/server.nix
 delete mode 100644 pkgs/servers/hockeypuck/sources.nix
 delete mode 100644 pkgs/servers/hockeypuck/web.nix

diff --git a/pkgs/by-name/ho/hockeypuck-web/package.nix b/pkgs/by-name/ho/hockeypuck-web/package.nix
new file mode 100644
index 000000000000..d267bba0f1f4
--- /dev/null
+++ b/pkgs/by-name/ho/hockeypuck-web/package.nix
@@ -0,0 +1,30 @@
+{
+  stdenv,
+  lib,
+  hockeypuck,
+  nixosTests,
+}:
+
+stdenv.mkDerivation {
+  pname = "hockeypuck-web";
+
+  inherit (hockeypuck) version src;
+
+  dontBuild = true; # We should just copy the web templates
+
+  installPhase = ''
+    mkdir -p $out/share/
+
+    cp -vr contrib/webroot $out/share/
+    cp -vr contrib/templates $out/share/
+  '';
+
+  passthru.tests = nixosTests.hockeypuck;
+
+  meta = {
+    description = "OpenPGP Key Server web resources";
+    homepage = "https://github.com/hockeypuck/hockeypuck";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/ho/hockeypuck/package.nix b/pkgs/by-name/ho/hockeypuck/package.nix
new file mode 100644
index 000000000000..a79bbf3f1186
--- /dev/null
+++ b/pkgs/by-name/ho/hockeypuck/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "hockeypuck";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "hockeypuck";
+    repo = "hockeypuck";
+    rev = finalAttrs.version;
+    sha256 = "0da3ffbqck0dr7d89gy2yillp7g9a4ziyjlvrm8vgkkg2fs8dlb1";
+  };
+
+  modRoot = "src/hockeypuck/";
+  vendorHash = null;
+  doCheck = false; # Uses networking for tests
+
+  passthru.tests = nixosTests.hockeypuck;
+
+  meta = {
+    description = "OpenPGP Key Server";
+    homepage = "https://github.com/hockeypuck/hockeypuck";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/servers/hockeypuck/server.nix b/pkgs/servers/hockeypuck/server.nix
deleted file mode 100644
index ad5254df27bd..000000000000
--- a/pkgs/servers/hockeypuck/server.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-let
-  sources = (import ./sources.nix) { inherit fetchFromGitHub; };
-in
-buildGoModule {
-  inherit (sources) pname version src;
-
-  modRoot = "src/hockeypuck/";
-  vendorHash = null;
-  doCheck = false; # Uses networking for tests
-
-  passthru.tests = nixosTests.hockeypuck;
-
-  meta = {
-    description = "OpenPGP Key Server";
-    homepage = "https://github.com/hockeypuck/hockeypuck";
-    license = lib.licenses.agpl3Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/servers/hockeypuck/sources.nix b/pkgs/servers/hockeypuck/sources.nix
deleted file mode 100644
index b504cd331410..000000000000
--- a/pkgs/servers/hockeypuck/sources.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ fetchFromGitHub }:
-
-let
-  pname = "hockeypuck";
-  version = "2.1.0";
-in
-{
-  inherit version pname;
-
-  src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = version;
-    sha256 = "0da3ffbqck0dr7d89gy2yillp7g9a4ziyjlvrm8vgkkg2fs8dlb1";
-  };
-}
diff --git a/pkgs/servers/hockeypuck/web.nix b/pkgs/servers/hockeypuck/web.nix
deleted file mode 100644
index 42fdaf5bff7f..000000000000
--- a/pkgs/servers/hockeypuck/web.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-let
-  sources = (import ./sources.nix) { inherit fetchFromGitHub; };
-in
-stdenv.mkDerivation {
-  pname = "${sources.pname}-web";
-
-  inherit (sources) version src;
-
-  dontBuild = true; # We should just copy the web templates
-
-  installPhase = ''
-    mkdir -p $out/share/
-
-    cp -vr contrib/webroot $out/share/
-    cp -vr contrib/templates $out/share/
-  '';
-
-  passthru.tests = nixosTests.hockeypuck;
-
-  meta = {
-    description = "OpenPGP Key Server web resources";
-    homepage = "https://github.com/hockeypuck/hockeypuck";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de165ae87e6e..eb5a59d5c51b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2799,10 +2799,6 @@ with pkgs;
     lua = lua5;
   };
 
-  hockeypuck = callPackage ../servers/hockeypuck/server.nix { };
-
-  hockeypuck-web = callPackage ../servers/hockeypuck/web.nix { };
-
   host = bind.host;
 
   hotdoc = python3Packages.callPackage ../development/tools/hotdoc { };
