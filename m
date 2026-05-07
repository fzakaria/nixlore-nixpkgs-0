From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] paperless-ngx.frontend: inherit meta
Date: Thu, 07 May 2026 00:03:48 +0000
Message-ID: <517478.patch.cbde22742238@nixpkgs.nixlore.dev>
In-Reply-To: <517478@nixpkgs.nixlore.dev>
References: <517478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517478/commits/cbde227422385b1421a5cd5e2b20bb9a06e1fc0c
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/frontend.nix | 3 +++
 pkgs/by-name/pa/paperless-ngx/package.nix  | 1 +
 2 files changed, 4 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
index 41109bfb2961..20f2843c7793 100644
--- a/pkgs/by-name/pa/paperless-ngx/frontend.nix
+++ b/pkgs/by-name/pa/paperless-ngx/frontend.nix
@@ -13,6 +13,7 @@
   xcbuild,
   src,
   version,
+  meta,
 }:
 let
   pnpm = pnpm_10;
@@ -82,4 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     runHook postInstall
   '';
+
+  inherit meta;
 })
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 570583fbf18c..ad7dad7afa95 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -283,6 +283,7 @@ python.pkgs.buildPythonApplication (
     passthru = {
       frontend = callPackage ./frontend.nix {
         inherit (finalAttrs) src version;
+        meta = removeAttrs finalAttrs.meta [ "mainProgram" ];
       };
       inherit
         nltkDataDir
