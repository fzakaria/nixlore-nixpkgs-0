From: "mkoppmann" <dev@mkoppmann.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: 2.11.1 -> 2.12.0
Date: Mon, 07 Dec 2026 02:09:32 +0000
Message-ID: <598556.patch.61e7699c5f3e@nixpkgs.nixlore.dev>
In-Reply-To: <598556@nixpkgs.nixlore.dev>
References: <598556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598556/commits/61e7699c5f3e0887026c8895741681a953dbf78c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security release.

https://pleroma.social/announcements/2026/12/04/pleroma-release-2.12.0/

(cherry picked from commit dba66eb2313e894794964a3320be6d5d44d2d49f)
---
 pkgs/by-name/pl/pleroma/mix.nix     | 39 +++++++++++++++++++----------
 pkgs/by-name/pl/pleroma/package.nix |  4 +--
 2 files changed, 28 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/pl/pleroma/mix.nix b/pkgs/by-name/pl/pleroma/mix.nix
index 6a26f66fc354..f78e4f9ce213 100644
--- a/pkgs/by-name/pl/pleroma/mix.nix
+++ b/pkgs/by-name/pl/pleroma/mix.nix
@@ -46,12 +46,12 @@ let
 
       bandit = buildMix rec {
         name = "bandit";
-        version = "1.14.0";
+        version = "1.14.1";
 
         src = fetchHex {
           pkg = "bandit";
           version = "${version}";
-          sha256 = "2d07630e4bf77b55240881386f7629bcc2f87426a299860b2d31c4ad77a48746";
+          sha256 = "87c7ee5e08fb5f22d4e072e681e1101266a21432889b08ef8d0cb0c1450f8bba";
         };
 
         beamDeps = [
@@ -694,14 +694,27 @@ let
         ];
       };
 
+      exif_stripper = buildMix rec {
+        name = "exif_stripper";
+        version = "0.1.3";
+
+        src = fetchHex {
+          pkg = "exif_stripper";
+          version = "${version}";
+          sha256 = "e1ab26d766205ae54be57c19ec70d408b020f3c31855b49d53a55460de81c6e1";
+        };
+
+        beamDeps = [ ];
+      };
+
       exile = buildMix rec {
         name = "exile";
-        version = "0.10.0";
+        version = "0.15.0";
 
         src = fetchHex {
           pkg = "exile";
           version = "${version}";
-          sha256 = "c62ee8fee565b5ac4a898d0dcd58d2b04fb5eec1655af1ddcc9eb582c6732c33";
+          sha256 = "eb520ea43e26793abff619d3bc3fda358b6bed5ea8ed4d3715f66b4b27ca438b";
         };
 
         beamDeps = [ elixir_make ];
@@ -815,15 +828,15 @@ let
 
       gen_smtp = buildRebar3 rec {
         name = "gen_smtp";
-        version = "0.15.0";
+        version = "1.3.0";
 
         src = fetchHex {
           pkg = "gen_smtp";
           version = "${version}";
-          sha256 = "29bd14a88030980849c7ed2447b8db6d6c9278a28b11a44cafe41b791205440f";
+          sha256 = "0b73fbf069864ecbce02fe653b16d3f35fd889d0fdd4e14527675565c39d84e6";
         };
 
-        beamDeps = [ ];
+        beamDeps = [ ranch ];
       };
 
       gettext = buildMix rec {
@@ -993,12 +1006,12 @@ let
 
       jose = buildMix rec {
         name = "jose";
-        version = "1.11.10";
+        version = "1.11.13";
 
         src = fetchHex {
           pkg = "jose";
           version = "${version}";
-          sha256 = "0d6cd36ff8ba174db29148fc112b5842186b68a90ce9fc2b3ec3afe76593e614";
+          sha256 = "15d8bd0f01ab29d1771e8da1f60f9c98725b23a17f7312cdd40e8e2757bd98c7";
         };
 
         beamDeps = [ ];
@@ -1512,12 +1525,12 @@ let
 
       phoenix_html = buildMix rec {
         name = "phoenix_html";
-        version = "3.3.4";
+        version = "3.3.5";
 
         src = fetchHex {
           pkg = "phoenix_html";
           version = "${version}";
-          sha256 = "0249d3abec3714aff3415e7ee3d9786cb325be3151e6c4b3021502c585bf53fb";
+          sha256 = "9966451c70e3080124b5a6b9b30f8a7927983528d890fd457f9eee4074dfa167";
         };
 
         beamDeps = [ plug ];
@@ -1926,12 +1939,12 @@ let
 
       ssl_verify_fun = buildRebar3 rec {
         name = "ssl_verify_fun";
-        version = "1.1.7";
+        version = "1.1.9";
 
         src = fetchHex {
           pkg = "ssl_verify_fun";
           version = "${version}";
-          sha256 = "fe4c190e8f37401d30167c8c405eda19469f34577987c76dde613e838bbc67f8";
+          sha256 = "19f24ad715ef6255d530b2f0db8b2d2191ae435b6527234e943f523e84ed0895";
         };
 
         beamDeps = [ ];
diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index 92778f3f5129..adade4f84d7d 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -19,14 +19,14 @@ let
 in
 beamPackages.mixRelease rec {
   pname = "pleroma";
-  version = "2.11.1";
+  version = "2.12.0";
 
   src = fetchFromForgejo {
     domain = "git.pleroma.social";
     owner = "pleroma";
     repo = "pleroma";
     rev = "v${version}";
-    hash = "sha256-oXMg6NJZZW8aQu8AONaqgty6JYp2C9uB6NK7LaM0Zpc=";
+    hash = "sha256-td2g84ZeuxXfCvEd1qL2niz0dVDrPQnE/l2jB5XpNso=";
   };
 
   patches = [ ./Revert-Config-Restrict-permissions-of-OTP-config.patch ];
