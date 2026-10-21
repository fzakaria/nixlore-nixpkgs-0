From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] openthread-border-router: enable readline
Date: Wed, 21 Oct 2026 14:30:03 +0000
Message-ID: <576866.patch.d059931ba096@nixpkgs.nixlore.dev>
In-Reply-To: <576866@nixpkgs.nixlore.dev>
References: <576866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576866/commits/d059931ba09630723c5e999997ae21ea036d5b85
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openthread-border-router/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index f27fdb391baf..c5349dd9aae7 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -14,6 +14,7 @@
   buildNpmPackage,
   libnftnl,
   libmnl,
+  readline,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getBin bashNonInteractive)
     libnftnl
     libmnl
+    readline
   ];
 
   cmakeFlags = [
@@ -76,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "OTBR_DBUS" true)
     (lib.cmakeBool "OTBR_TREL" true)
     (lib.cmakeBool "OTBR_NFTABLES" true)
+    (lib.cmakeFeature "OT_READLINE" "readline")
 
     (lib.cmakeFeature "OTBR_VERSION" finalAttrs.version)
     # otbr-agent aborts on startup with "Vendor name must be set." unless a vendor
