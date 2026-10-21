From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobilizon: use system cacerts for both certifi and castore dependency
Date: Wed, 21 Oct 2026 11:05:56 +0000
Message-ID: <576789.patch.d3ff7c6a28cf@nixpkgs.nixlore.dev>
In-Reply-To: <576789@nixpkgs.nixlore.dev>
References: <576789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576789/commits/d3ff7c6a28cf3560ba79a83f232f6b24ec325c39
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses https://github.com/NixOS/nixpkgs/issues/576541 for mobilizon
---
 pkgs/by-name/mo/mobilizon/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/mo/mobilizon/package.nix b/pkgs/by-name/mo/mobilizon/package.nix
index 5df63c96cbc9..a03e8f8be802 100644
--- a/pkgs/by-name/mo/mobilizon/package.nix
+++ b/pkgs/by-name/mo/mobilizon/package.nix
@@ -8,6 +8,7 @@
   applyPatches,
   git,
   cmake,
+  cacert,
   nixosTests,
   nixfmt,
   mobilizon-frontend ? callPackage ./frontend.nix { },
@@ -60,6 +61,16 @@ beamPackages.mixRelease rec {
             cp $src/priv/cldr/locales/* $out/lib/erlang/lib/ex_cldr-${old.version}/priv/cldr/locales/
           '';
         });
+        certifi = prev.certifi.overrideAttrs (old: {
+          postInstall = old.postInstall or "" + ''
+            find . -type f -name cacerts.pem -exec ln -sfn '${cacert}/etc/ssl/certs/ca-bundle.crt' {} \;
+          '';
+        });
+        castore = prev.castore.overrideAttrs (old: {
+          postInstall = old.postInstall or "" + ''
+            find . -type f -name cacerts.pem -exec ln -sfn '${cacert}/etc/ssl/certs/ca-bundle.crt' {} \;
+          '';
+        });
 
         # The remainder are Git dependencies (and their deps) that are not supported by mix2nix currently.
         web_push_encryption = beamPackages.buildMix {
