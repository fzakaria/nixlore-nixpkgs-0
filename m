From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-domain-list-community: 20260122141558 -> 20260129053508
Date: Thu, 29 Jan 2026 17:34:06 +0000
Message-ID: <485094.patch.987603f07d25@nixpkgs.nixlore.dev>
In-Reply-To: <485094@nixpkgs.nixlore.dev>
References: <485094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485094/commits/987603f07d2574196d93b28ff65d11f1ed51f3e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-domain-list-community/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
index 526331e167b5..5e3bd2262227 100644
--- a/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
+++ b/pkgs/by-name/v2/v2ray-domain-list-community/package.nix
@@ -9,12 +9,12 @@
 let
   generator = pkgsBuildBuild.buildGoModule rec {
     pname = "v2ray-domain-list-community";
-    version = "20260122141558";
+    version = "20260129053508";
     src = fetchFromGitHub {
       owner = "v2fly";
       repo = "domain-list-community";
       rev = version;
-      hash = "sha256-MmtAA+SR8a6glzAuKaqH3z/cqKlYUQNRzymtPlOrbcg=";
+      hash = "sha256-Nm9LmAgJQwlRit2oreWyTymbu1PZjTpu2LH5twU0X6o=";
     };
     vendorHash = "sha256-9tXv+rDBowxDN9gH4zHCr4TRbic4kijco3Y6bojJKRk=";
     meta = {
@@ -35,11 +35,13 @@ stdenv.mkDerivation {
   buildPhase = ''
     runHook preBuild
     ${generator}/bin/domain-list-community -datapath $src/data
+    ${generator}/bin/datdump --inputdata=dlc.dat --exportlists=_all_
     runHook postBuild
   '';
   installPhase = ''
     runHook preInstall
-    install -Dm644 dlc.dat $out/share/v2ray/geosite.dat
+    install -Dm644 dlc.dat           $out/share/v2ray/geosite.dat
+    install -Dm644 dlc.dat_plain.yml $out/share/v2ray/geosite.dat_plain.yml
     runHook postInstall
   '';
   passthru = {
