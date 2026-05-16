From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] google-amber: run `preInstall` and `postInstall` hooks
Date: Sat, 16 May 2026 16:21:08 +0000
Message-ID: <521003.patch.b091b7dcd23c@nixpkgs.nixlore.dev>
In-Reply-To: <521003@nixpkgs.nixlore.dev>
References: <521003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521003/commits/b091b7dcd23c8203c97303431cb55414464f88dc
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-amber/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/go/google-amber/package.nix b/pkgs/by-name/go/google-amber/package.nix
index 451587170440..8620de8f7864 100644
--- a/pkgs/by-name/go/google-amber/package.nix
+++ b/pkgs/by-name/go/google-amber/package.nix
@@ -96,9 +96,13 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 -t $out/bin amber image_diff
     wrapProgram $out/bin/amber \
       --suffix VK_LAYER_PATH : ${vulkan-validation-layers}/share/vulkan/explicit_layer.d
+
+    runHook postInstall
   '';
 
   passthru.tests.lavapipe =
