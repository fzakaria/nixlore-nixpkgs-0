From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] uhd: install missing log_add_impl.hpp header
Date: Wed, 30 Sep 2026 17:40:38 +0000
Message-ID: <568744.patch.86cff73b8161@nixpkgs.nixlore.dev>
In-Reply-To: <568744@nixpkgs.nixlore.dev>
References: <568744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568744/commits/86cff73b8161363c53386137c7368ad3550790b5
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhd/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/uh/uhd/package.nix b/pkgs/by-name/uh/uhd/package.nix
index 0c989c988a90..43e630a68c57 100644
--- a/pkgs/by-name/uh/uhd/package.nix
+++ b/pkgs/by-name/uh/uhd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch2,
   fetchFromGitHub,
   cmake,
   pkg-config,
@@ -192,6 +193,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
 
+  # Add missing log_add_impl.hpp to the installed headers.
+  # https://github.com/EttusResearch/uhd/pull/945
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/EttusResearch/uhd/commit/6bc1d4d011825b2dca6d60b1cfb327dc07c63414.patch?full_index=1";
+      hash = "sha256-Rx1B3za4sFbX3d6Vj8bVaPvPunNwc4Ir0WiXjLDgoQk=";
+    })
+  ];
+
   # Build only the host software
   preConfigure = "cd host";
 
