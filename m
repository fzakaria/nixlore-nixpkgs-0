From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nbytes: enable `structuredAttrs`, `strictDeps`, and multiple outputs
Date: Sun, 06 Sep 2026 14:39:24 +0000
Message-ID: <560569.patch.303384d3a0bb@nixpkgs.nixlore.dev>
In-Reply-To: <560569@nixpkgs.nixlore.dev>
References: <560569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560569/commits/303384d3a0bb726b836e3ca6159252844bdd1d52
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbytes/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/nb/nbytes/package.nix b/pkgs/by-name/nb/nbytes/package.nix
index b886e53522f1..145012080436 100644
--- a/pkgs/by-name/nb/nbytes/package.nix
+++ b/pkgs/by-name/nb/nbytes/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "nbytes";
   version = "0.1.4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "nbytes";
@@ -20,6 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-etCRWjak7tKL6dKlQR7SD6HXx/mn/8gnR4l+CAjoQgA=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [
     cmake
     validatePkgConfig
