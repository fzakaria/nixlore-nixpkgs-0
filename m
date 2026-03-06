From: "DSeeLP" <46624152+DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shairport-sync: use new names of pipewire and pulseaudio backends
Date: Fri, 06 Mar 2026 14:27:05 +0000
Message-ID: <497238.patch.33b4d77b8527@nixpkgs.nixlore.dev>
In-Reply-To: <497238@nixpkgs.nixlore.dev>
References: <497238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497238/commits/33b4d77b8527b826eab9498896407c51e0e6907f
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pipewire and pulseaudio backends where renamed from `pw` to
`pipewire` and from `pa` to `pulseaudio` in shairport-sync 5.0.

See https://github.com/mikebrady/shairport-sync/commit/b405c0b89651aaa276cfa1fabb36e2b2ba38fb7a#diff-49473dca262eeab3b4a43002adb08b4db31020d190caaad1594b47f1d5daa810
---
 .../services/networking/shairport-sync.nix       | 16 +++++++++++++---
 pkgs/by-name/sh/shairport-sync/package.nix       |  4 ++--
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index ca2aa156b773..f4296396967c 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -38,13 +38,13 @@ in
       settings = mkOption {
         type = configFormat.type;
         default = {
-          general.output_backend = "pa";
+          general.output_backend = "pulseaudio";
           diagnostics.log_verbosity = 1;
         };
         example = {
           general = {
             name = "NixOS Shairport";
-            output_backend = "pw";
+            output_backend = "pipewire";
           };
           metadata = {
             enabled = "yes";
@@ -112,13 +112,23 @@ in
   ###### implementation
 
   config = mkIf config.services.shairport-sync.enable {
+    assertions = [
+      {
+        assertion = config.services.shairport-sync.settings.general.output_backend or null != "pw";
+        message = "shairport-sync 5.0 renamed the pipewire backend from 'pw' to 'pipewire'";
+      }
+      {
+        assertion = config.services.shairport-sync.settings.general.output_backend or null != "pa";
+        message = "shairport-sync 5.0 renamed the pulseaudio backend from 'pa' to 'pulseaudio'";
+      }
+    ];
 
     services.avahi.enable = true;
     services.avahi.publish.enable = true;
     services.avahi.publish.userServices = true;
 
     services.shairport-sync.settings = {
-      general.output_backend = lib.mkDefault "pa";
+      general.output_backend = lib.mkDefault "pulseaudio";
       diagnostics.log_verbosity = lib.mkDefault 1;
     };
 
diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index 6039d6409450..be279d8affd2 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -119,8 +119,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-ssl=openssl"
   ]
   ++ optional enableAvahi "--with-avahi"
-  ++ optional enablePulse "--with-pa"
-  ++ optional enablePipewire "--with-pw"
+  ++ optional enablePulse "--with-pulseaudio"
+  ++ optional enablePipewire "--with-pipewire"
   ++ optional enableAlsa "--with-alsa"
   ++ optional enableSndio "--with-sndio"
   ++ optional enableAo "--with-ao"
