From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bambu-studio: add passthru.updateScript
Date: Tue, 08 Sep 2026 08:01:25 +0000
Message-ID: <561180.patch.169a3c95a033@nixpkgs.nixlore.dev>
In-Reply-To: <561180@nixpkgs.nixlore.dev>
References: <561180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561180/commits/169a3c95a03314d9fd747ccb89f220fd3b3f4555
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bambu-studio/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index a1ecd28f0552..45242ef6acdf 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -46,6 +46,7 @@
   # 3D viewport blank on NVIDIA proprietary GL; routes through Mesa + zink.
   # https://github.com/NixOS/nixpkgs/issues/498311
   withNvidiaGLWorkaround ? false,
+  nix-update-script,
 }:
 let
   wxGTK' =
@@ -234,6 +235,8 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/README.md $out/share/BambuStudio/README.md
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "PC Software for BambuLab's 3D printers";
     homepage = "https://github.com/bambulab/BambuStudio";
