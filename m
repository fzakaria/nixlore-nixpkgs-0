From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: use system cacerts for both certifi and castore dependency
Date: Wed, 21 Oct 2026 11:09:14 +0000
Message-ID: <576791.patch.1c052bb42f2a@nixpkgs.nixlore.dev>
In-Reply-To: <576791@nixpkgs.nixlore.dev>
References: <576791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576791/commits/1c052bb42f2aa807e3da0f47b1d3a3aff3d630a2
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses https://github.com/NixOS/nixpkgs/issues/576541 for pleroma
---
 pkgs/by-name/pl/pleroma/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index 9872b6d1f24b..d1a3f140ed99 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -6,6 +6,7 @@
   fetchHex,
   file,
   cmake,
+  cacert,
   nixosTests,
   writeText,
   vips,
@@ -66,6 +67,17 @@ beamPackages.mixRelease rec {
           jason
         ];
       };
+      certifi = prev.certifi.overrideAttrs (old: {
+        postInstall = old.postInstall or "" + ''
+          find . -type f -name cacerts.pem -exec ln -sfn '${cacert}/etc/ssl/certs/ca-bundle.crt' {} \;
+        '';
+      });
+      castore = prev.castore.overrideAttrs (old: {
+        postInstall = old.postInstall or "" + ''
+          find . -type f -name cacerts.pem -exec ln -sfn '${cacert}/etc/ssl/certs/ca-bundle.crt' {} \;
+        '';
+      });
+
       # mix2nix does not support git dependencies yet,
       # so we need to add them manually
       captcha = beamPackages.buildMix {
