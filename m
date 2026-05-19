From: "picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pleroma: 2.10.0 -> 2.10.2
Date: Tue, 19 May 2026 14:54:35 +0000
Message-ID: <521967.patch.bb12c34fb63a@nixpkgs.nixlore.dev>
In-Reply-To: <521967@nixpkgs.nixlore.dev>
References: <521967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521967/commits/bb12c34fb63a46f3045401530257ac751f08aac0
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to fight a few dev dependencies with elixir 1.18. Removed the
problematic listener by patching the mix.ex files.
---
 pkgs/by-name/pl/pleroma/mix.nix     | 80 +++++++++++++++++++++++------
 pkgs/by-name/pl/pleroma/package.nix | 38 ++++++++------
 2 files changed, 88 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/pl/pleroma/mix.nix b/pkgs/by-name/pl/pleroma/mix.nix
index 391703350132..14f404c78941 100644
--- a/pkgs/by-name/pl/pleroma/mix.nix
+++ b/pkgs/by-name/pl/pleroma/mix.nix
@@ -46,12 +46,12 @@ let
 
       bandit = buildMix rec {
         name = "bandit";
-        version = "1.5.7";
+        version = "1.10.4";
 
         src = fetchHex {
           pkg = "bandit";
           version = "${version}";
-          sha256 = "f2dd92ae87d2cbea2fa9aa1652db157b6cba6c405cb44d4f6dd87abba41371cd";
+          sha256 = "a5faf501042ac1f31d736d9d4a813b3db4ef812e634583b6a457b0928798a51d";
         };
 
         beamDeps = [
@@ -853,12 +853,12 @@ let
 
       hackney = buildRebar3 rec {
         name = "hackney";
-        version = "1.18.2";
+        version = "1.20.1";
 
         src = fetchHex {
           pkg = "hackney";
           version = "${version}";
-          sha256 = "af94d5c9f97857db257090a4a10e5426ecb6f4918aa5cc666798566ae14b65fd";
+          sha256 = "fe9094e5f1a2a2c0a7d10918fee36bfec0ec2a979994cff8cfe8058cd9af38e3";
         };
 
         beamDeps = [
@@ -1139,12 +1139,12 @@ let
 
       mimerl = buildRebar3 rec {
         name = "mimerl";
-        version = "1.4.0";
+        version = "1.5.0";
 
         src = fetchHex {
           pkg = "mimerl";
           version = "${version}";
-          sha256 = "13af15f9f68c65884ecca3a3891d50a7b57d82152792f3e19d88650aa126b144";
+          sha256 = "db648ce065bae14ea84ca8b5dd123f42f49417cef693541110bf6f9e9be9ecc4";
         };
 
         beamDeps = [ ];
@@ -1330,6 +1330,40 @@ let
         ];
       };
 
+      oban_met = buildMix rec {
+        name = "oban_met";
+        version = "1.0.5";
+
+        src = fetchHex {
+          pkg = "oban_met";
+          version = "${version}";
+          sha256 = "64664d50805bbfd3903aeada1f3c39634652a87844797ee400b0bcc95a28f5ea";
+        };
+
+        beamDeps = [ oban ];
+      };
+
+      oban_web = buildMix rec {
+        name = "oban_web";
+        version = "2.11.6";
+
+        src = fetchHex {
+          pkg = "oban_web";
+          version = "${version}";
+          sha256 = "576d94b705688c313694c2c114ca21aa0f8f2ad1b9ca45c052c5ba316d3e8d10";
+        };
+
+        beamDeps = [
+          jason
+          oban
+          oban_met
+          phoenix
+          phoenix_html
+          phoenix_live_view
+          phoenix_pubsub
+        ];
+      };
+
       octo_fetch = buildMix rec {
         name = "octo_fetch";
         version = "0.4.0";
@@ -1458,12 +1492,14 @@ let
 
       phoenix_live_view = buildMix rec {
         name = "phoenix_live_view";
-        version = "0.19.5";
+        version = "1.1.19";
 
+        builInputs = [
+        ];
         src = fetchHex {
           pkg = "phoenix_live_view";
           version = "${version}";
-          sha256 = "b2eaa0dd3cfb9bd7fb949b88217df9f25aed915e986a28ad5c8a0d054e7ca9d3";
+          sha256 = "sha256-1a01fWshVipbQx8K0J3+dtuc5WSMaUnxqsM0yMRFXTI=";
         };
 
         beamDeps = [
@@ -1472,8 +1508,10 @@ let
           phoenix_html
           phoenix_template
           phoenix_view
+          plug
           telemetry
         ];
+
       };
 
       phoenix_pubsub = buildMix rec {
@@ -1540,12 +1578,12 @@ let
 
       plug = buildMix rec {
         name = "plug";
-        version = "1.18.1";
+        version = "1.19.1";
 
         src = fetchHex {
           pkg = "plug";
           version = "${version}";
-          sha256 = "57a57db70df2b422b564437d2d33cf8d33cd16339c1edb190cd11b1a3a546cc2";
+          sha256 = "560a0017a8f6d5d30146916862aaf9300b7280063651dd7e532b8be168511e62";
         };
 
         beamDeps = [
@@ -1740,6 +1778,19 @@ let
         beamDeps = [ ];
       };
 
+      quic = buildRebar3 rec {
+        name = "quic";
+        version = "0.10.2";
+
+        src = fetchHex {
+          pkg = "quic";
+          version = "${version}";
+          sha256 = "7c196a66973c877a59768a5687f0a0610ff11817254d0a4e45cc4e3a16b1d00b";
+        };
+
+        beamDeps = [ ];
+      };
+
       ranch = buildRebar3 rec {
         name = "ranch";
         version = "2.2.0";
@@ -1969,12 +2020,12 @@ let
 
       thousand_island = buildMix rec {
         name = "thousand_island";
-        version = "1.3.14";
+        version = "1.4.3";
 
         src = fetchHex {
           pkg = "thousand_island";
           version = "${version}";
-          sha256 = "d0d24a929d31cdd1d7903a4fe7f2409afeedff092d277be604966cd6aa4307ef";
+          sha256 = "6e4ce09b0fd761a58594d02814d40f77daff460c48a7354a15ab353bb998ea0b";
         };
 
         beamDeps = [ telemetry ];
@@ -2077,16 +2128,15 @@ let
 
       vix = buildMix rec {
         name = "vix";
-        version = "0.26.0";
+        version = "0.36.0";
 
         src = fetchHex {
           pkg = "vix";
           version = "${version}";
-          sha256 = "71b0a79ae7f199cacfc8e679b0e4ba25ee47dc02e182c5b9097efb29fbe14efd";
+          sha256 = "92f912b4e90c453f92942742105bcdb367ad53406759da251bd2e587e33f4134";
         };
 
         beamDeps = [
-          castore
           cc_precompiler
           elixir_make
         ];
diff --git a/pkgs/by-name/pl/pleroma/package.nix b/pkgs/by-name/pl/pleroma/package.nix
index ffe434bf14f9..f2459737c136 100644
--- a/pkgs/by-name/pl/pleroma/package.nix
+++ b/pkgs/by-name/pl/pleroma/package.nix
@@ -2,7 +2,7 @@
   beam,
   lib,
   fetchFromGitHub,
-  fetchFromGitLab,
+  fetchFromForgejo,
   fetchHex,
   file,
   cmake,
@@ -19,14 +19,14 @@ let
 in
 beamPackages.mixRelease rec {
   pname = "pleroma";
-  version = "2.10.0";
+  version = "2.10.2";
 
-  src = fetchFromGitLab {
+  src = fetchFromForgejo {
     domain = "git.pleroma.social";
     owner = "pleroma";
     repo = "pleroma";
     rev = "v${version}";
-    sha256 = "sha256-kW4AcOYHtm8lVXRroDCUM7jY7o39JHx/J/mfy2XfBgs=";
+    sha256 = "sha256-5BFzV2alNDjO/bS08+V4idzFaXQLr+4pNlLLXayBqIE=";
   };
 
   patches = [ ./Revert-Config-Restrict-permissions-of-OTP-config.patch ];
@@ -72,7 +72,7 @@ beamPackages.mixRelease rec {
         name = "captcha";
         version = "0.1.0";
 
-        src = fetchFromGitLab {
+        src = fetchFromForgejo {
           domain = "git.pleroma.social";
           owner = "pleroma/elixir-libraries";
           repo = "elixir-captcha";
@@ -96,7 +96,7 @@ beamPackages.mixRelease rec {
       oban_plugins_lazarus = beamPackages.buildMix {
         name = "oban_plugins_lazarus";
         version = "0.1.0";
-        src = fetchFromGitLab {
+        src = fetchFromForgejo {
           domain = "git.pleroma.social";
           owner = "pleroma/elixir-libraries";
           repo = "oban_plugins_lazarus";
@@ -109,7 +109,7 @@ beamPackages.mixRelease rec {
         name = "remote_ip";
         version = "0.1.5";
 
-        src = fetchFromGitLab {
+        src = fetchFromForgejo {
           domain = "git.pleroma.social";
           owner = "pleroma/elixir-libraries";
           repo = "remote_ip";
@@ -136,15 +136,23 @@ beamPackages.mixRelease rec {
 
       syslog = prev.syslog.override { buildPlugins = with beamPackages; [ pc ]; };
 
+      phoenix_live_view = prev.phoenix_live_view.override {
+        # This listener breaks with elixir 1.18.
+        # It's only using for dev, let's remove it.
+        postPatch = ''
+          sed -i '/listeners: \[Phoenix.CodeReloader\]/d' mix.exs
+        '';
+      };
+
+      oban_web = prev.oban_web.override {
+        # This listener breaks with elixir 1.18.
+        # It's only using for dev, let's remove it.
+        postPatch = ''
+          sed -i '/listeners: \[Phoenix.CodeReloader\]/d' mix.exs
+        '';
+      };
+
       vix = prev.vix.override {
-        # TOREMOVE override when upstream bumps the dependency. See
-        # https://git.pleroma.social/pleroma/pleroma/-/issues/3393
-        src = fetchFromGitHub {
-          owner = "akash-akya";
-          repo = "vix";
-          tag = "v0.36.0";
-          hash = "sha256-14gqzu5TBbgrqCU4+qz0jWCK6Ar5JvmKKLcfgz5BHtw=";
-        };
         nativeBuildInputs = [ pkg-config ];
         buildInputs = [
           vips
