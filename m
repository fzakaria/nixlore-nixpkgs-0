From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frigate: 0.18.1 -> 0.18.2
Date: Fri, 16 Oct 2026 22:27:41 +0000
Message-ID: <575015.patch.258f2c8de0d2@nixpkgs.nixlore.dev>
In-Reply-To: <575015@nixpkgs.nixlore.dev>
References: <575015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575015/commits/258f2c8de0d28833c78c21e0baa0f2ec5c541796
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blakeblackshear/frigate/releases/tag/v0.18.2

Fixes:
https://github.com/blakeblackshear/frigate/security/advisories/GHSA-qjjw-3v66-279f
https://github.com/blakeblackshear/frigate/security/advisories/GHSA-93xj-hg88-ffg7
https://github.com/blakeblackshear/frigate/security/advisories/GHSA-3cxh-fj2f-h497
---
 nixos/modules/services/video/frigate.nix | 9 +++++++++
 pkgs/by-name/fr/frigate/package.nix      | 4 ++--
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 6ee20f7cf582..7ca838b46d92 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -328,6 +328,9 @@ in
               # Pass info about the request
               proxy_set_header X-Original-Method $request_method;
               proxy_set_header X-Original-URL $scheme://$http_host$request_uri;
+              # set by the go2rtc stream locations; client headers are not forwarded, so
+              # this cannot be spoofed
+              proxy_set_header X-Go2rtc-Stream-Proxy $go2rtc_stream_proxy;
               proxy_set_header X-Server-Port $server_port;
               proxy_set_header Content-Length "";
 
@@ -464,6 +467,8 @@ in
               nginxAuthRequest
               + nginxProxySettings
               + ''
+                # tells /auth to apply the go2rtc stream checks
+                set $go2rtc_stream_proxy 1;
                 limit_except GET {
                     deny  all;
                 }
@@ -477,6 +482,8 @@ in
               nginxAuthRequest
               + nginxProxySettings
               + ''
+                # tells /auth to apply the go2rtc stream checks
+                set $go2rtc_stream_proxy 1;
                 limit_except GET {
                     deny  all;
                 }
@@ -504,6 +511,8 @@ in
               nginxAuthRequest
               + nginxProxySettings
               + ''
+                # tells /auth to apply the go2rtc stream checks
+                set $go2rtc_stream_proxy 1;
                 limit_except POST {
                     deny  all;
                 }
diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 63fed8008502..0b02614bbc0b 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -66,7 +66,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "frigate";
-  version = "0.18.1";
+  version = "0.18.2";
   pyproject = false;
 
   src = fetchFromGitHub {
@@ -74,7 +74,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "blakeblackshear";
     repo = "frigate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CLl55iXxt/lE0GE/OO2vXXMvNb+g6Hc9lZYyjkV/Bjk=";
+    hash = "sha256-uu+TCH5QW6OZhPyA/QiORnqIsVxT+h3FDocv1K/cDNk=";
   };
 
   patches = [
