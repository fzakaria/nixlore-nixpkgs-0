From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buteo-syncfw: Add patches needed for Lomiri
Date: Wed, 11 Mar 2026 14:04:40 +0000
Message-ID: <498884.patch.f4e4d5175094@nixpkgs.nixlore.dev>
In-Reply-To: <498884@nixpkgs.nixlore.dev>
References: <498884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498884/commits/f4e4d5175094f8631293e56354df993d4a81ee4e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buteo-syncfw/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/bu/buteo-syncfw/package.nix b/pkgs/by-name/bu/buteo-syncfw/package.nix
index 995c1c2ab369..c3d50e4a8d26 100644
--- a/pkgs/by-name/bu/buteo-syncfw/package.nix
+++ b/pkgs/by-name/bu/buteo-syncfw/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchDebianPatch,
   gitUpdater,
   testers,
   dbus,
@@ -29,7 +30,28 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-WZ70dFrQeHO0c9MM3wS8aWMd0DDhTW9Ks4hhw7pPmu8=";
   };
 
+  patches = [
+    # Make systemd service activatable via dbus
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname;
+      version = "0.11.10";
+      debianRevision = "1";
+      patch = "2000-systemd-dbus-activation.patch";
+      hash = "sha256-zo/wOAw3rEQGrg8L0vJwDKitDQf4fi2Z2ajfdGWaBLw=";
+    })
+
+    # Add functionality needed in Lomiri
+    (fetchDebianPatch {
+      inherit (finalAttrs) pname;
+      version = "0.11.10";
+      debianRevision = "1";
+      patch = "2004_Add-method-to-enable-disable-sync-profiles-for-a-specific-service.patch";
+      hash = "sha256-EpZb1HgiM5tM09GFeQBvkWmsYnUXjzeTE6Ima8eI9cI=";
+    })
+  ];
+
   postPatch = ''
+    # TODO Send this upstream, Debian ships a similar change but with more changes to the install location
     # Wildcard breaks file installation (tries to run ~ "install source/* target/*")
     substituteInPlace doc/doc.pri \
       --replace-fail 'htmldocs.files = $${PWD}/html/*' 'htmldocs.files = $${PWD}/html' \
