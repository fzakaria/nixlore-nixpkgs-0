From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.plotly-chart-card: pin nodejs to nodejs_22
Date: Sat, 03 Jan 2026 11:16:05 +0000
Message-ID: <476556.patch.238fd48fdfe5@nixpkgs.nixlore.dev>
In-Reply-To: <476556@nixpkgs.nixlore.dev>
References: <476556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476556/commits/238fd48fdfe5d0a9eaf74c65055f4e7c30f8fa93
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/plotly-chart-card/package.nix      | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix
index d868f674497c..8388b37d3b01 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/plotly-chart-card/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  nodejs_22,
   buildNpmPackage,
   buildGoModule,
   fetchFromGitHub,
@@ -24,7 +25,7 @@ let
   };
 in
 
-buildNpmPackage rec {
+buildNpmPackage.override { nodejs = nodejs_22; } rec {
   pname = "plotly-graph-card";
   version = "3.3.5";
 
