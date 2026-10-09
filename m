From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlstarlet: add passthru update script
Date: Fri, 09 Oct 2026 15:04:59 +0000
Message-ID: <572159.patch.345f507b3425@nixpkgs.nixlore.dev>
In-Reply-To: <572159@nixpkgs.nixlore.dev>
References: <572159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572159/commits/345f507b3425813e2b109cfc55533a6379e2e3df
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlstarlet/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/xm/xmlstarlet/package.nix b/pkgs/by-name/xm/xmlstarlet/package.nix
index 5c7ba4734f4c..9e1d2b7951ca 100644
--- a/pkgs/by-name/xm/xmlstarlet/package.nix
+++ b/pkgs/by-name/xm/xmlstarlet/package.nix
@@ -2,10 +2,17 @@
   lib,
   stdenv,
   fetchFromGitHub,
+
+  # nativeBuildInputs
   autoreconfHook,
   pkg-config,
+
+  # buildInputs
   libxml2,
   libxslt,
+
+  # passthru
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmlstarlet";
@@ -42,6 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s xml $out/bin/xmlstarlet
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Command line tool for manipulating and querying XML data";
     homepage = "https://xmlstarlet.github.io/";
