From: "manuelbb-upb" <mmanberk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] virtualbox: add `qtwayland` to `buildInputs`
Date: Thu, 19 Feb 2026 08:48:59 +0000
Message-ID: <492016.patch.9566e5e37040@nixpkgs.nixlore.dev>
In-Reply-To: <492016@nixpkgs.nixlore.dev>
References: <492016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492016/commits/9566e5e37040f4d664852e6dd11c92f78618da76
X-GitHub-Login: manuelbb-upb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With QT6, `qtwayland` has to be explicitly added to `buildInputs`
to enable native wayland support, see #219724.
---
 pkgs/applications/virtualization/virtualbox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 450b97ac906e..a8be5d27f5a8 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -171,6 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optionals (!headless) [
     qtbase
     qttools
+    qtwayland
     qtscxml
     libxinerama
     SDL2
