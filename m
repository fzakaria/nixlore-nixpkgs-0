From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orca-slicer: Remove file from output root
Date: Tue, 16 Sep 2025 16:59:36 +0000
Message-ID: <443506.patch.26fbdf99d537@nixpkgs.nixlore.dev>
In-Reply-To: <443506@nixpkgs.nixlore.dev>
References: <443506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443506/commits/26fbdf99d5378698e11fbdeeaca26074484cc9be
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-slicer/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index b8c2e79c6b3e..244ac7fcd3c7 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -212,6 +212,10 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  postInstall = ''
+    rm $out/LICENSE.txt
+  '';
+
   meta = {
     description = "G-code generator for 3D printers (Bambu, Prusa, Voron, VzBot, RatRig, Creality, etc.)";
     homepage = "https://github.com/SoftFever/OrcaSlicer";
