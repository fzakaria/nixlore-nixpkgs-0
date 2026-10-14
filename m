From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.weather-radar-card: 3.10.0 -> 3.13.0
Date: Wed, 14 Oct 2026 23:33:09 +0000
Message-ID: <574192.patch.8058403dcc02@nixpkgs.nixlore.dev>
In-Reply-To: <574192@nixpkgs.nixlore.dev>
References: <574192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574192/commits/8058403dcc0276853d003fece6db25e8d862dd28
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpettitt/weather-radar-card/compare/v3.10.0...v3.13.0

Changelog: https://github.com/jpettitt/weather-radar-card/blob/refs/tags/v3.13.0/CHANGELOG.md
---
 .../weather-radar-card/package.nix                       | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
index c4cb21726a6b..2330e3af2f68 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "weather-radar-card";
-  version = "3.10.0";
+  version = "3.13.0";
 
   src = fetchFromGitHub {
     owner = "jpettitt";
     repo = "weather-radar-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UzmCHEVbg9Ulj4wZabe7XyM4Ao7VPKjRgQe6cxPrLKM=";
+    hash = "sha256-RbaHls0pvsFZppNX8EtFluNZ7QUnWdapuECCAHM/oLU=";
   };
 
   postPatch = ''
@@ -23,14 +23,13 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsFetcherVersion = 2;
   npmFlags = [ "--legacy-peer-deps" ];
-  npmDepsHash = "sha256-BUBEMG6GXULUx7nKws9oDmqdr4IW+FQt/1ChskE3aZg=";
+  npmDepsHash = "sha256-6zs7AflM9ZqXXK2Tvm+1R8W+Ejyg7k7Tc8IpG4/3vFA=";
 
   installPhase = ''
     runHook preInstall
 
     mkdir $out
-    shopt -s extglob
-    cp -r dist/!(*.gz) $out/
+    cp -r dist/* $out/
 
     runHook postInstall
   '';
