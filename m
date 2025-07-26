From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] heroic: add our UMU to PATH
Date: Sat, 26 Jul 2025 21:07:59 +0000
Message-ID: <428704.patch.8ad0551e9027@nixpkgs.nixlore.dev>
In-Reply-To: <428704@nixpkgs.nixlore.dev>
References: <428704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428704/commits/8ad0551e90278fb4a4f801c2054140e0f8ff1e56
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to use our fhsenved UMU instead of Heroic's
auto-downloaded no-longer-fhsenved one.
---
 pkgs/by-name/he/heroic/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/he/heroic/package.nix b/pkgs/by-name/he/heroic/package.nix
index 98e7a13e125c..b6c161c470dc 100644
--- a/pkgs/by-name/he/heroic/package.nix
+++ b/pkgs/by-name/he/heroic/package.nix
@@ -15,6 +15,7 @@
   legendary-heroic,
   nile,
   comet-gog,
+  umu-launcher,
 }:
 
 let
@@ -89,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper "${electron}/bin/electron" "$out/bin/heroic" \
       --inherit-argv0 \
+      --suffix PATH ":" "${umu-launcher}/bin" \
       --set ELECTRON_FORCE_IS_PACKAGED 1 \
       --add-flags --disable-gpu-compositing \
       --add-flags $out/opt/heroic/resources/app.asar \
