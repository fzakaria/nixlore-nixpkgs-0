From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openmono: add coordinated update script
Date: Wed, 02 Dec 2026 21:23:18 +0000
Message-ID: <596814.patch.4162807a594d@nixpkgs.nixlore.dev>
In-Reply-To: <596814@nixpkgs.nixlore.dev>
References: <596814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596814/commits/4162807a594d4b085af3d7d8bb94c1ccaba8e513
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (openai/gpt-6.1-sol)
---
 pkgs/by-name/op/openmono-kinky/package.nix |  6 +++++-
 pkgs/by-name/op/openmono-nerd/package.nix  |  6 +++++-
 pkgs/by-name/op/openmono/package.nix       | 17 +++++++++++++++++
 3 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openmono-kinky/package.nix b/pkgs/by-name/op/openmono-kinky/package.nix
index 9b34b56bc566..940531f24174 100644
--- a/pkgs/by-name/op/openmono-kinky/package.nix
+++ b/pkgs/by-name/op/openmono-kinky/package.nix
@@ -4,11 +4,15 @@
   fetchurl,
   unzip,
   installFonts,
+  openmono,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openmono-kinky";
-  version = "1.001";
+
+  # openmono's updateScript also updates this version.
+  # nixpkgs-update: no auto update
+  inherit (openmono) version;
 
   strictDeps = true;
   __structuredAttrs = true;
diff --git a/pkgs/by-name/op/openmono-nerd/package.nix b/pkgs/by-name/op/openmono-nerd/package.nix
index 55a0bce9613a..761d40ed8a0e 100644
--- a/pkgs/by-name/op/openmono-nerd/package.nix
+++ b/pkgs/by-name/op/openmono-nerd/package.nix
@@ -4,11 +4,15 @@
   fetchurl,
   unzip,
   installFonts,
+  openmono,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openmono-nerd";
-  version = "1.001";
+
+  # openmono's updateScript also updates this version.
+  # nixpkgs-update: no auto update
+  inherit (openmono) version;
 
   strictDeps = true;
   __structuredAttrs = true;
diff --git a/pkgs/by-name/op/openmono/package.nix b/pkgs/by-name/op/openmono/package.nix
index c89aa599c105..cc940b518c37 100644
--- a/pkgs/by-name/op/openmono/package.nix
+++ b/pkgs/by-name/op/openmono/package.nix
@@ -4,6 +4,9 @@
   fetchurl,
   unzip,
   installFonts,
+  nix-update-script,
+  openmono-nerd,
+  openmono-kinky,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -32,6 +35,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -Dm644 OFL.txt "$out/share/doc/${finalAttrs.pname}/OFL.txt"
   '';
 
+  passthru = {
+    inherit openmono-nerd openmono-kinky;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=^v([0-9.]+)$"
+        "--subpackage"
+        "openmono-nerd"
+        "--subpackage"
+        "openmono-kinky"
+      ];
+    };
+  };
+
   meta = {
     description = "Monospace font family for code and terminals with ligatures, nine weights and five widths";
     homepage = "https://github.com/anomalyco/openmono";
