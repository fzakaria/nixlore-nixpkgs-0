From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flightgear: add updateScript
Date: Sat, 14 Mar 2026 22:03:19 +0000
Message-ID: <499930.patch.766567760418@nixpkgs.nixlore.dev>
In-Reply-To: <499930@nixpkgs.nixlore.dev>
References: <499930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499930/commits/766567760418c7a2945752e50d082eef366ad2b3
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flightgear/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 52e11166b4d8..5b1d89423184 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -30,6 +30,7 @@
   qt5,
   glew,
   curl,
+  nix-update-script,
 }:
 
 let
@@ -109,6 +110,8 @@ stdenv.mkDerivation rec {
     rm -rf "$out/appdir"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Flight simulator";
     maintainers = with lib.maintainers; [
