From: "Param Pal Singh" <singhparampal97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unsloth-desktop: 0.1.804-beta -> 0.1.808-beta
Date: Sun, 06 Sep 2026 16:07:41 +0000
Message-ID: <560589.patch.4f6865a0b251@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589/commits/4f6865a0b251acdb1a71f1ba29209af17f9b1f85
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- unsloth-desktop: 0.1.806-beta -> 0.1.808-beta
- The app's runtime installer resolves AMD GPU gfx targets via a
  lspci name lookup; without pciutils in the FHS environment, AMD
  hosts fall back to CPU-only torch.
- add glib-networking for exporting GIO_EXTRA_MODULES
- add updateScript

Assisted-by: opencode (GLM glm-5.3-flash)
---
 pkgs/by-name/un/unsloth-desktop/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unsloth-desktop/package.nix b/pkgs/by-name/un/unsloth-desktop/package.nix
index c23cb74a4a03..ea17c3fc3151 100644
--- a/pkgs/by-name/un/unsloth-desktop/package.nix
+++ b/pkgs/by-name/un/unsloth-desktop/package.nix
@@ -3,12 +3,14 @@
   stdenv,
   cacert,
   buildFHSEnv,
+  nix-update-script,
   fetchurl,
   dpkg,
+  glib-networking,
 }:
 
 let
-  version = "0.1.804-beta";
+  version = "0.1.808-beta";
 
   unsloth-desktop-unwrapped = stdenv.mkDerivation {
     pname = "unsloth-desktop-unwrapped";
@@ -16,7 +18,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/unslothai/unsloth/releases/download/v${version}/Unsloth-Desktop-Ubuntu.deb";
-      hash = "sha256-DrHbR7pGeTtvlPIDZD0SPO6pUf792Rskd1x1ANMmpfw=";
+      hash = "sha256-cyKUax4L5foIOT6RyOeGnbH72kpLFKjWtYv0cJszkLw=";
     };
 
     nativeBuildInputs = [ dpkg ];
@@ -60,11 +62,15 @@ buildFHSEnv {
       libnghttp2
       nodejs_24
       cacert
+      gcc
+      pciutils
     ];
 
   profile = ''
     export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
+    export GIO_EXTRA_MODULES="${glib-networking}/lib/gio/modules:$GIO_EXTRA_MODULES"
     export WEBKIT_DISABLE_DMABUF_RENDERER=1
+    export CC=gcc
   '';
 
   runScript = "${unsloth-desktop-unwrapped}/usr/bin/unsloth-studio";
@@ -78,7 +84,13 @@ buildFHSEnv {
       $out/share/icons/hicolor/128x128/apps/unsloth-studio.png
   '';
 
-  passthru = { inherit unsloth-desktop-unwrapped; };
+  passthru = {
+    inherit unsloth-desktop-unwrapped;
+    updateScript = nix-update-script {
+      attrPath = "unsloth-desktop.unsloth-desktop-unwrapped";
+      extraArgs = [ "--version=unstable" ];
+    };
+  };
 
   meta = {
     description = "Desktop application for running and training AI models locally";
