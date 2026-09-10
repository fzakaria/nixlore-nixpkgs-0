From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trunk-io: modernize slightly
Date: Thu, 10 Sep 2026 19:39:15 +0000
Message-ID: <561982.patch.ae275b7de03b@nixpkgs.nixlore.dev>
In-Reply-To: <561982@nixpkgs.nixlore.dev>
References: <561982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561982/commits/ae275b7de03be93b4a4377aaae7f55b99c59a0dc
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/tr/trunk-io/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tr/trunk-io/package.nix b/pkgs/by-name/tr/trunk-io/package.nix
index 51269ae99270..58752dd1f72b 100644
--- a/pkgs/by-name/tr/trunk-io/package.nix
+++ b/pkgs/by-name/tr/trunk-io/package.nix
@@ -8,6 +8,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "trunk-io";
   version = "1.3.4";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://trunk.io/releases/launcher/${finalAttrs.version}/trunk";
     hash = "sha256-ifvdjHtjZJ7rFHlBV1e4mJA8BB5ztJt4Ao29ZOyjCHo=";
@@ -18,7 +21,11 @@ stdenv.mkDerivation (finalAttrs: {
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
+
     install -D $src $out/bin/trunk
+
+    runHook postInstall
   '';
 
   passthru.updateScript = ./update.sh;
