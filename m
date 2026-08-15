From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: rename references to {static,dynamic}Config{Options,File}
Date: Sat, 15 Aug 2026 20:30:53 +0000
Message-ID: <553100.patch.02e1d69b702b@nixpkgs.nixlore.dev>
In-Reply-To: <553100@nixpkgs.nixlore.dev>
References: <553100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553100/commits/02e1d69b702ba23af2b56c11d4de70c210dd7357
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pangolin.nix | 4 ++--
 nixos/tests/authelia.nix                       | 4 ++--
 nixos/tests/pangolin.nix                       | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 37fb0935be87..6fb724788838 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -457,7 +457,7 @@ in
       enable = true;
       group = "fossorial";
       dataDir = "${cfg.dataDir}/config/traefik";
-      staticConfigOptions = {
+      install.settings = {
         providers.http = {
           endpoint = "http://localhost:${toString finalSettings.server.internal_port}/api/v1/traefik-config";
           pollInterval = "5s";
@@ -495,7 +495,7 @@ in
           };
         };
       };
-      dynamicConfigOptions = {
+      routing.settings = {
         http = {
           middlewares.redirect-to-https.redirectScheme.scheme = "https";
           routers = {
diff --git a/nixos/tests/authelia.nix b/nixos/tests/authelia.nix
index 256c92cd706e..fe1802c294f1 100644
--- a/nixos/tests/authelia.nix
+++ b/nixos/tests/authelia.nix
@@ -54,7 +54,7 @@
         services.traefik = {
           enable = true;
 
-          dynamicConfigOptions = {
+          dynamic.settings = {
             tls.certificates =
               let
                 certDir = pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
@@ -128,7 +128,7 @@
             };
           };
 
-          staticConfigOptions = {
+          install.settings = {
             global = {
               checkNewVersion = false;
               sendAnonymousUsage = false;
diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
index dc69f8116ae1..1a82a612411d 100644
--- a/nixos/tests/pangolin.nix
+++ b/nixos/tests/pangolin.nix
@@ -99,7 +99,7 @@ in
             };
           };
           # set up local ca server, so we can get our certs signed without going on the internet
-          traefik.staticConfigOptions.certificatesResolvers.letsencrypt.acme.caServer =
+          traefik.install.settings.certificatesResolvers.letsencrypt.acme.caServer =
             lib.mkForce "https://${nodes.acme.test-support.acme.caDomain}/dir";
         };
       };
