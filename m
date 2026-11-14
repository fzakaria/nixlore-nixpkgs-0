From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] dnsdist: reduce closure size
Date: Sat, 14 Nov 2026 01:43:24 +0000
Message-ID: <587931.patch.ee56277de7c5@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/ee56277de7c5c3dc7f9bebe80294f94a6771d31f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsdist/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/dn/dnsdist/package.nix b/pkgs/by-name/dn/dnsdist/package.nix
index 1cf041eaf3db..51430d39ad87 100644
--- a/pkgs/by-name/dn/dnsdist/package.nix
+++ b/pkgs/by-name/dn/dnsdist/package.nix
@@ -23,6 +23,7 @@
   systemd,
   xdp-tools,
   zlib,
+  removeReferencesTo,
 }:
 let
   lua = lua5_2_compat;
@@ -46,6 +47,14 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-aM2xhk8Jesvbn5t+lu8tlb11lHM8thQ3Qf//VTcjri0=";
     })
   ];
+
+  # Avoid embedding /nix/store paths
+  postConfigure = ''
+    sed -i -E \
+      '/PKG_CONFIG_PATH=/ s#/nix/store/[0-9a-z]{32}-#/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-#g' \
+      config.h
+  '';
+
   nativeBuildInputs = [
     cargo
     pkg-config
@@ -53,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     python3.pkgs.pyyaml
     rustPlatform.cargoSetupHook
+    removeReferencesTo
   ];
 
   buildInputs = [
@@ -102,6 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  postFixup = ''
+    remove-references-to -t ${boost.dev} $out/bin/dnsdist
+  '';
+
   passthru.tests = nixosTests.dnsdist;
 
   meta = {
