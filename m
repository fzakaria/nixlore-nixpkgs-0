From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] fribidi: add pango/libass in passthru.tests
Date: Sun, 27 Sep 2026 08:18:46 +0000
Message-ID: <567373.patch.3b39b2d0dab3@nixpkgs.nixlore.dev>
In-Reply-To: <567373@nixpkgs.nixlore.dev>
References: <567373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567373/commits/3b39b2d0dab31bd72cb1d851df4c923a181fd6b5
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fribidi/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix
index 5ba9a58fbfb0..6d36dd5cb5f1 100644
--- a/pkgs/by-name/fr/fribidi/package.nix
+++ b/pkgs/by-name/fr/fribidi/package.nix
@@ -9,6 +9,10 @@
   fixDarwinDylibNames,
   python3,
   testers,
+
+  # for passthru.tests
+  pango,
+  libass,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
     };
+    inherit pango libass;
   };
 
   meta = {
