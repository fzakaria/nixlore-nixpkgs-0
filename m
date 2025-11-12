From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam: allow override to enable debug mode
Date: Wed, 12 Nov 2025 09:48:07 +0000
Message-ID: <460887.patch.343c1251c759@nixpkgs.nixlore.dev>
In-Reply-To: <460887@nixpkgs.nixlore.dev>
References: <460887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460887/commits/343c1251c7598bf3acc40d8618031a62b8ffc6e5
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be applied using the following snippet:

```nix
security.pam.package = pkgs.pam.override { debugMode = true; };
```
---
 pkgs/by-name/li/linux-pam/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index dc1d0bffdb37..9559bae721c5 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -28,6 +28,7 @@
     lib.meta.availableOn stdenv.hostPlatform audit
     # cross-compilation only works from platforms with linux headers
     && lib.meta.availableOn stdenv.buildPlatform linuxHeaders,
+  debugMode ? false, # warning: slower execution due to debug makes VM tests fail!
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -96,7 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "audit" withAudit)
     (lib.mesonEnable "pam_lastlog" (!stdenv.hostPlatform.isMusl)) # TODO: switch to pam_lastlog2, pam_lastlog is deprecated and broken on musl
     (lib.mesonEnable "pam_unix" true)
-    # (lib.mesonBool "pam-debug" true) # warning: slower execution due to debug makes VM tests fail!
     (lib.mesonOption "sysconfdir" "etc") # relative to meson prefix, which is $out
     (lib.mesonEnable "elogind" false)
     (lib.mesonEnable "econf" false)
@@ -104,7 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "nis" false)
     (lib.mesonBool "xtests" false)
     (lib.mesonBool "examples" false)
-  ];
+  ]
+  # warning: slower execution due to debug makes VM tests fail!
+  ++ lib.optional debugMode (lib.mesonBool "pam-debug" true);
 
   postInstall = ''
     moveToOutput sbin/pam_namespace_helper $scripts
