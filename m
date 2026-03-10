From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud{32,33}: move to pkgs/by-name
Date: Tue, 10 Mar 2026 11:30:41 +0000
Message-ID: <498519.patch.346648a94fb2@nixpkgs.nixlore.dev>
In-Reply-To: <498519@nixpkgs.nixlore.dev>
References: <498519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498519/commits/346648a94fb20ff67a19ae1b09f40103877eb408
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud32/package.nix | 19 +++++++
 pkgs/by-name/ne/nextcloud33/package.nix | 41 +++++++++++++++
 pkgs/servers/nextcloud/default.nix      | 69 -------------------------
 pkgs/top-level/all-packages.nix         |  5 --
 4 files changed, 60 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/ne/nextcloud32/package.nix
 create mode 100644 pkgs/by-name/ne/nextcloud33/package.nix
 delete mode 100644 pkgs/servers/nextcloud/default.nix

diff --git a/pkgs/by-name/ne/nextcloud32/package.nix b/pkgs/by-name/ne/nextcloud32/package.nix
new file mode 100644
index 000000000000..d509da5378b1
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud32/package.nix
@@ -0,0 +1,19 @@
+{
+  nextcloud33,
+  nextcloud32Packages,
+  fetchurl,
+}:
+
+(nextcloud33.override {
+  nextcloudPackages = nextcloud32Packages;
+}).overrideAttrs
+  (
+    finalAttrs: oldAttrs: {
+      version = "32.0.6";
+
+      src = fetchurl {
+        url = "https://download.nextcloud.com/server/releases/nextcloud-${finalAttrs.version}.tar.bz2";
+        hash = "sha256-RLwz/A4xplC7UguxI8CqplGbf3uThhM9Vhred+U/cTA=";
+      };
+    }
+  )
diff --git a/pkgs/by-name/ne/nextcloud33/package.nix b/pkgs/by-name/ne/nextcloud33/package.nix
new file mode 100644
index 000000000000..e7e232c6dce9
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud33/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nixosTests,
+  nextcloud33Packages,
+  nextcloudPackages ? nextcloud33Packages,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "nextcloud";
+  version = "33.0.0";
+
+  src = fetchurl {
+    url = "https://download.nextcloud.com/server/releases/nextcloud-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-b3cwkCJpyHn58q1KoKInyxa1QI7kbwk/aL0yYz90Gr8=";
+  };
+
+  passthru = {
+    tests = nixosTests.nextcloud;
+    packages = nextcloudPackages;
+  };
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/
+    cp -R . $out/
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://nextcloud.com/changelog/#${
+      lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
+    }";
+    description = "Sharing solution for files, calendars, contacts and more";
+    homepage = "https://nextcloud.com";
+    teams = [ lib.teams.nextcloud ];
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
deleted file mode 100644
index 6b21667d761d..000000000000
--- a/pkgs/servers/nextcloud/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  nixosTests,
-  nextcloud32Packages,
-  nextcloud33Packages,
-}:
-
-let
-  generic =
-    {
-      version,
-      hash,
-      eol ? false,
-      extraVulnerabilities ? [ ],
-      packages,
-    }:
-    stdenvNoCC.mkDerivation rec {
-      pname = "nextcloud";
-      inherit version;
-
-      src = fetchurl {
-        url = "https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2";
-        inherit hash;
-      };
-
-      passthru = {
-        tests = lib.filterAttrs (
-          key: _: (lib.hasSuffix (lib.versions.major version) key)
-        ) nixosTests.nextcloud;
-        inherit packages;
-      };
-
-      installPhase = ''
-        runHook preInstall
-        mkdir -p $out/
-        cp -R . $out/
-        runHook postInstall
-      '';
-
-      meta = {
-        changelog = "https://nextcloud.com/changelog/#${lib.replaceStrings [ "." ] [ "-" ] version}";
-        description = "Sharing solution for files, calendars, contacts and more";
-        homepage = "https://nextcloud.com";
-        teams = [ lib.teams.nextcloud ];
-        license = lib.licenses.agpl3Plus;
-        platforms = lib.platforms.linux;
-        knownVulnerabilities =
-          extraVulnerabilities ++ (lib.optional eol "Nextcloud version ${version} is EOL");
-      };
-    };
-in
-{
-  nextcloud32 = generic {
-    version = "32.0.6";
-    hash = "sha256-RLwz/A4xplC7UguxI8CqplGbf3uThhM9Vhred+U/cTA=";
-    packages = nextcloud32Packages;
-  };
-
-  nextcloud33 = generic {
-    version = "33.0.0";
-    hash = "sha256-b3cwkCJpyHn58q1KoKInyxa1QI7kbwk/aL0yYz90Gr8=";
-    packages = nextcloud33Packages;
-  };
-
-  # tip: get the sha with:
-  # curl 'https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha256'
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c85ac4ed6fb3..1f908e3470b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3017,11 +3017,6 @@ with pkgs;
 
   libnma-gtk4 = libnma.override { withGtk4 = true; };
 
-  inherit (callPackages ../servers/nextcloud { })
-    nextcloud32
-    nextcloud33
-    ;
-
   nextcloud32Packages = callPackage ../servers/nextcloud/packages { ncVersion = "32"; };
   nextcloud33Packages = callPackage ../servers/nextcloud/packages { ncVersion = "33"; };
 
